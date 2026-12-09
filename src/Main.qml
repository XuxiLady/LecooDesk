import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
ApplicationWindow {
 id: win; width: 980; height: 760; minimumWidth: 820; minimumHeight: 700; visible: true
 title: tr.window_title; color: win.tone("#0d1319","#f3f7f4")
 property var s: backend ? backend.state : ({soc:0,low:65,high:80,enabled:false,active:false,ready:false,error:"",mock:true,logLevel:2,hours:72,startup:false,effectiveDark:false,warningRequired:true,warningText:"",monitorEnabled:true,monitorBackground:true,version:"",language:"system"})
 // All visible text comes from the string table in i18n.py, in the chosen language.
 // Copied on each language change, so the labels stay valid while the app shuts down.
 property var tr: backend ? backend.strings : ({})
 Connections { target: backend; function onLanguageChanged() { win.tr = backend.strings } }
 property bool dark: s.effectiveDark === true
 function tone(a,b) { return dark ? a : b }
 property bool rangeDirty: Math.round(range.first.value) !== s.low || Math.round(range.second.value) !== s.high
 property string rangeHint: rangeDirty ? (s.active ? tr.hint_dirty_active.arg(s.low).arg(s.high) : tr.hint_dirty_off) : (s.active ? tr.hint_active.arg(s.low).arg(s.high) : tr.hint_saved)
 property int page: 0
 property int savedLow: -1
 property int savedHigh: -1
 property int savedLog: -1
 property int savedHours: -1
 function syncSettings() {
  if (savedLow !== s.low || savedHigh !== s.high) { range.first.value = s.low; range.second.value = s.high; savedLow = s.low; savedHigh = s.high }
  if (savedLog !== s.logLevel) { level.currentIndex = s.logLevel; savedLog = s.logLevel }
  if (savedHours !== s.hours) { retention.value = s.hours; savedHours = s.hours }
 }
 Component.onCompleted: syncSettings()
 Connections { target: backend; function onChanged() { win.syncSettings() } }
 font.family: "Microsoft YaHei UI"
 onVisibleChanged: { if (typeof powerMonitor !== "undefined" && powerMonitor) powerMonitor.setVisible(visible && visibility !== Window.Minimized) }
 onVisibilityChanged: function(visibility) { if (typeof powerMonitor !== "undefined" && powerMonitor) powerMonitor.setVisible(visible && visibility !== Window.Minimized) }
 onClosing: function(close) { close.accepted = false; backend.requestClose() }
 component LabelText: Text { color: win.tone("#e6ecef","#1b2b22"); font.pixelSize: 14 }
 component ActionButton: Button {
  id:action; implicitHeight:40; implicitWidth:Math.max(100,label.implicitWidth+28)
  contentItem: Text { id:label; text:action.text; color:action.enabled ? win.tone("#c9f4da","#245d39") : win.tone("#6b8278","#8b9e91"); font:action.font; horizontalAlignment:Text.AlignHCenter; verticalAlignment:Text.AlignVCenter }
  background: Rectangle { radius:10; color:action.down ? win.tone("#376449","#b9ddc6") : action.hovered ? win.tone("#31573f","#c7e5d2") : win.tone("#254633","#ddf0e4"); border.color:win.tone("#3a634a","#a3c9b0"); Behavior on color { ColorAnimation { duration:150 } } }
 }
 component Toggle: Switch {
  id:toggle; implicitWidth:52; implicitHeight:32
  indicator: Rectangle { implicitWidth:48; implicitHeight:26; x:2; y:(toggle.height-height)/2; radius:13; color:toggle.checked ? win.tone("#8fd9ac","#4d9c6a") : win.tone("#36454e","#c3cfc8"); Behavior on color { ColorAnimation { duration:180 } }
   Rectangle { width:20; height:20; radius:10; y:3; x:toggle.checked ? 25 : 3; color:toggle.checked ? win.tone("#183225","#ffffff") : win.tone("#abb9c0","#ffffff"); Behavior on x { NumberAnimation { duration:180; easing.type:Easing.OutCubic } } }
  }
 }
 // A fixed-size model keeps the selection when the language changes the labels.
 component Choice: ComboBox {
  id:choice; property var labels:[]; model:labels.length; displayText:labels[currentIndex] || ""; implicitWidth:230
  delegate: ItemDelegate { required property int index; width:choice.width; text:choice.labels[index]; highlighted:choice.highlightedIndex === index }
 }
 component Panel: Rectangle { Behavior on color { ColorAnimation { duration:180 } } color: win.tone("#182129","#ffffff"); radius: 22; border.color: win.tone("#26333d","#d6e1d9") }
 RowLayout {
  anchors.fill: parent; anchors.margins: 28; spacing: 28
  ColumnLayout {
   Layout.preferredWidth: 180; Layout.maximumWidth: 180; Layout.minimumWidth: 180; Layout.fillHeight: true; spacing: 12
   LabelText { text: "LecooDesk"; font.pixelSize: 23; font.bold: true; color: win.tone("#b5e7cc","#245d39") }
   LabelText { text: tr.studio_tag.arg(s.version); color: win.tone("#677e8b","#718278"); font.pixelSize: 10; Layout.bottomMargin: 38 }
   Repeater {
    model: [tr.nav_battery, tr.nav_monitor, tr.nav_settings, tr.nav_help]
    delegate: Rectangle {
     required property int index; required property string modelData
     Layout.fillWidth:true; height:48; radius:12
     color:win.page === index ? win.tone("#20372d","#e0eee5") : win.tone("#0d1319","#f3f7f4")
     Behavior on color { ColorAnimation { duration:240; easing.type:Easing.InOutQuad } }
     Rectangle {
      anchors.fill:parent; radius:parent.radius
      color:win.tone("#b9dfc7","#3e8058")
      opacity:nav.containsMouse && win.page !== index ? 0.045 : 0
      Behavior on opacity { NumberAnimation { duration:260; easing.type:Easing.OutCubic } }
     }
     LabelText { anchors.left: parent.left; anchors.leftMargin: 18; anchors.verticalCenter: parent.verticalCenter; text: modelData; color: win.page === index ? win.tone("#c7f6dc","#245d39") : win.tone("#8fa3ae","#62766a") }
     MouseArea { id: nav; anchors.fill: parent; hoverEnabled: true; onClicked: win.page = index }
    }
   }
   Item { Layout.fillHeight: true }
   ActionButton { text: tr.restore_exit; onClicked: backend.requestExit() }
   LabelText { text: s.mock ? tr.mode_demo : "● N155A · IT5571-07"; font.pixelSize: 11; color: win.tone("#85a594","#51795f") }
   LabelText { text: tr.local_only; font.pixelSize: 11; color: win.tone("#637780","#718278") }
  }
  ColumnLayout {
   Layout.fillWidth: true; Layout.fillHeight: true; spacing: 18
   LabelText { text: page === 0 ? tr.headline_battery : page === 1 ? tr.headline_monitor : page === 2 ? tr.headline_settings : tr.headline_help; font.pixelSize: 29; font.bold: true; Layout.topMargin: 10 }
   LabelText { text: page === 0 ? tr.sub_battery : tr.sub_other; color: win.tone("#8299a5","#61756a"); Layout.bottomMargin: 10 }
   StackLayout {
    id: pages; currentIndex: page; Layout.fillWidth: true; Layout.fillHeight: true
    onCurrentIndexChanged: pageFade.restart()
    NumberAnimation { id: pageFade; target: pages; property: "opacity"; from: 0.94; to: 1; duration: 180; easing.type: Easing.OutCubic }
    ColumnLayout {
     spacing: 18
     Panel {
      Layout.fillWidth: true; Layout.preferredHeight: 170
      RowLayout {
       anchors.fill: parent; anchors.margins: 26
       ColumnLayout {
        LabelText { text: tr.current_charge; color: win.tone("#90a8b3","#61756a") }
        LabelText { text: s.soc + "%"; font.pixelSize: 52; font.bold: true }
        LabelText { text: s.active ? tr.status_active : s.enabled ? tr.status_pending : tr.status_off; color: s.active ? win.tone("#9ee5ba","#296f43") : win.tone("#92a4af","#61756a") }
       }
       Item { Layout.fillWidth: true }
       Rectangle {
        width: 150; height: 70; radius: 18; color: win.tone("#243b32","#e0efe5"); border.color: win.tone("#74c697","#5ca878"); border.width: 2
        Rectangle { anchors.left: parent.left; anchors.leftMargin: 7; anchors.verticalCenter: parent.verticalCenter; height: 56; radius: 12; width: Math.max(0,136 * s.soc / 100); color: win.tone("#9cdeb8","#72bb8b"); Behavior on width { NumberAnimation { duration: 700; easing.type: Easing.OutCubic } } }
       }
      }
     }
     Panel {
      Layout.fillWidth: true; Layout.preferredHeight: 285
      ColumnLayout {
       anchors.fill: parent; anchors.margins: 26; spacing: 12
       RowLayout {
        LabelText { text: tr.charge_range; font.pixelSize: 20; font.bold: true; Layout.fillWidth: true }
        Toggle { checked: s.enabled; enabled: s.ready; onClicked: { if (checked) backend.activate(Math.round(range.first.value),Math.round(range.second.value)); else backend.enable(false) } }
       }
       RowLayout {
        LabelText { text: tr.start_charge.arg(Math.round(range.first.value)); color: win.tone("#a7dfbd","#296f43"); Layout.fillWidth: true }
        LabelText { text: tr.stop_charge.arg(Math.round(range.second.value)); color: win.tone("#a7dfbd","#296f43") }
       }
       EdgeRangeSlider {
        id: range
        objectName: "thresholdRange"
        Layout.fillWidth: true
        from: 0; to: 100; stepSize: 1; minimumGap: 10
        first.value: 65; second.value: 80
        trackColor: win.tone("#33434d","#c9d8ce")
        rangeColor: win.tone("#a6e3bf","#5ba475")
        leftColor: win.tone("#d0f3dc","#ffffff")
        rightColor: leftColor
        leftBorder: win.tone("#5a9e74","#4a9563")
        rightBorder: leftBorder
       }
       RowLayout {
        LabelText { text: "0%"; color: win.tone("#657c88","#718278"); Layout.fillWidth: true }
        LabelText { text: "100%"; color: win.tone("#657c88","#718278") }
       }
       RowLayout {
        LabelText { objectName:"rangeStatus"; text:win.rangeHint; wrapMode:Text.Wrap; color: win.tone("#8397a3","#61756a"); Layout.fillWidth: true; font.pixelSize: 12 }
        ActionButton { objectName:"applyRange"; Layout.minimumWidth:112; Layout.maximumWidth:112; Layout.preferredWidth:112
         text:win.rangeDirty || s.rangeSaveFailed ? tr.range_apply : s.active ? tr.range_active : tr.range_saved
         enabled:win.rangeDirty || s.rangeSaveFailed
         onClicked: backend.thresholds(Math.round(range.first.value),Math.round(range.second.value)) }
       }
       LabelText { text: tr.firmware_note; color: win.tone("#637985","#718278"); font.pixelSize: 11; wrapMode: Text.Wrap; Layout.fillWidth: true }
      }
     }
     Item { Layout.fillHeight: true }
    }
    MonitorPage { objectName:"monitorPage"; dark:win.dark; tr:win.tr; service:powerMonitor; Layout.fillWidth:true; Layout.fillHeight:true }
    ScrollView {
     id: settingsScroll; clip:true; contentWidth:availableWidth
     ColumnLayout {
      width:settingsScroll.availableWidth; spacing:18
      Panel {
       Layout.fillWidth:true; Layout.preferredHeight:110
       RowLayout { anchors.fill:parent; anchors.margins:24
        ColumnLayout { LabelText { text:tr.language_title; font.pixelSize:19 } LabelText { text:tr.language_desc; color:win.tone("#8299a5","#61756a"); font.pixelSize:11 } }
        Item { Layout.fillWidth:true }
        Choice { objectName:"languageSelector"; labels:[tr.language_system,"中文","English"]; currentIndex:s.language === "en" ? 2 : s.language === "zh" ? 1 : 0; onActivated: backend.setLanguage(["system","zh","en"][currentIndex]) }
       }
      }
      Panel {
       Layout.fillWidth:true; Layout.preferredHeight:110
       RowLayout { anchors.fill:parent; anchors.margins:24
        ColumnLayout { LabelText { text:tr.theme_title; font.pixelSize:19 } LabelText { text:tr.theme_desc; color:win.tone("#8299a5","#61756a"); font.pixelSize:11 } }
        Item { Layout.fillWidth:true }
        Choice { objectName:"themeSelector"; labels:[tr.theme_system,tr.theme_light,tr.theme_dark]; currentIndex:s.theme === "dark" ? 2 : s.theme === "light" ? 1 : 0; onActivated: backend.setTheme(["system","light","dark"][currentIndex]) }
       }
      }
      Panel {
       Layout.fillWidth:true; Layout.preferredHeight:254
       ColumnLayout { anchors.fill:parent;anchors.margins:24;spacing:10
        RowLayout { LabelText {text:tr.monitor_title;font.pixelSize:19;Layout.fillWidth:true} Toggle {objectName:"monitorEnabled";checked:s.monitorEnabled;onClicked:backend.monitoringOptions(checked,s.monitorBackground)} }
        RowLayout {LabelText{text:tr.monitor_mode;Layout.fillWidth:true} Choice { objectName:"monitorMode";labels:[tr.monitor_background,tr.monitor_visible];currentIndex:s.monitorBackground?0:1;onActivated:backend.monitoringOptions(s.monitorEnabled,currentIndex===0)} }
        RowLayout {
         LabelText { text:tr.power_source; Layout.fillWidth:true }
         Choice {
          objectName:"powerSource"
          enabled:!s.mock
          labels:[tr.source_windows,tr.source_ec]
          currentIndex:s.monitorSource==="ec" ? 1 : 0
          onActivated:backend.setMonitorSource(currentIndex===1 ? "ec" : "windows")
         }
        }
        LabelText {text:tr.monitor_desc;wrapMode:Text.Wrap;Layout.fillWidth:true;color:win.tone("#8299a5","#61756a");font.pixelSize:12}
        LabelText {text:tr.history_path.arg(powerMonitor ? powerMonitor.state.path : "");wrapMode:Text.WrapAnywhere;Layout.fillWidth:true;color:win.tone("#728995","#718278");font.pixelSize:11}
       }
      }
      Panel {
       Layout.fillWidth:true; Layout.preferredHeight:135
       ColumnLayout { anchors.fill:parent; anchors.margins:24
        RowLayout { LabelText { text:tr.startup_title; font.pixelSize:19; Layout.fillWidth:true } Toggle { checked:s.startup; onClicked:backend.startup(checked) } }
        LabelText { text:tr.startup_desc; color:win.tone("#8299a5","#61756a"); font.pixelSize:12; wrapMode:Text.Wrap; Layout.fillWidth:true }
       }
      }
      Panel {
       Layout.fillWidth:true; Layout.preferredHeight:340
       ColumnLayout { anchors.fill:parent; anchors.margins:24; spacing:14
        LabelText { text:tr.logs_title; font.pixelSize:20; font.bold:true }
        RowLayout { LabelText { text:tr.log_level; Layout.fillWidth:true } Choice { id:level; objectName:"logLevel"; labels:[tr.log_off,tr.log_basic,tr.log_detailed]; currentIndex:2 } }
        RowLayout { LabelText { text:tr.log_hours; Layout.fillWidth:true } SpinBox { id:retention; objectName:"retentionHours"; from:1; to:720; value:72; editable:true } }
        LabelText { text:tr.log_path.arg(s.logPath); color:win.tone("#8299a5","#61756a"); font.pixelSize:11; wrapMode:Text.WrapAnywhere; Layout.fillWidth:true }
        LabelText { visible:!!s.logNotice; text:s.logNotice || ""; color:win.tone("#f3b8ab","#9d2926"); font.pixelSize:11; wrapMode:Text.Wrap; Layout.fillWidth:true }
        RowLayout { ActionButton { text:tr.open_logs; onClicked:backend.openLogs() } Item { Layout.fillWidth:true } ActionButton { text:tr.save_logs; onClicked:backend.loggingOptions(level.currentIndex,retention.value) } }
        LabelText { text:tr.logs_note; color:win.tone("#728995","#718278"); font.pixelSize:11; Layout.fillWidth:true }
       }
      }
      Item { Layout.preferredHeight:12 }
     }
    }
    ScrollView {
     id:helpScroll; clip:true; contentWidth:availableWidth
     ColumnLayout {
      width:helpScroll.availableWidth; spacing:18
      Rectangle {
       Layout.fillWidth:true; implicitHeight:warningHelp.implicitHeight+56; radius:18; color:win.tone("#412d2d","#fff0ed"); border.width:2; border.color:"#b94a48"
       ColumnLayout { id:warningHelp; anchors.left:parent.left; anchors.right:parent.right; anchors.top:parent.top; anchors.margins:24; spacing:12
        LabelText { text:tr.warning_banner; font.pixelSize:21; font.bold:true; color:win.tone("#f3b8ab","#9d2926") }
        LabelText { text:s.warningText; wrapMode:Text.Wrap; Layout.fillWidth:true; lineHeight:1.4; color:win.tone("#f3b8ab","#9d2926") }
       }
      }
      Panel {
       Layout.fillWidth:true; implicitHeight:helpContent.implicitHeight+56
       ColumnLayout { id:helpContent; anchors.left:parent.left; anchors.right:parent.right; anchors.top:parent.top; anchors.margins:24; spacing:18
        LabelText { text:tr.help_title; font.pixelSize:23; font.bold:true }
        LabelText { Layout.fillWidth:true; wrapMode:Text.Wrap; lineHeight:1.5; text:tr.help_body; color:win.tone("#a2b3bc","#50695a") }
       }
      }
     }
    }

   }
   Rectangle {
    Layout.fillWidth:true; Layout.preferredHeight: s.error ? errorText.implicitHeight + 28 : 0; visible: !!s.error; radius:12; color:win.tone("#412d2d","#fff0ed")
    LabelText { id:errorText; anchors.fill:parent; anchors.margins:14; text:s.error; color:win.tone("#f3b8ab","#9d2926"); wrapMode:Text.Wrap }
    Behavior on Layout.preferredHeight { NumberAnimation { duration:180 } }
   }
  }
 }
 Dialog {
  id:riskDialog; objectName:"startupRiskDialog"; modal:true; dim:true; closePolicy:Popup.NoAutoClose
  visible:backend && s.warningRequired; anchors.centerIn:parent; width:Math.min(win.width-64,700); padding:26
  background: Rectangle { radius:20; color:win.tone("#241b1e","#fffafa"); border.width:3; border.color:"#b94a48" }
  header: Rectangle { implicitHeight:86; color:"transparent"
   RowLayout { anchors.fill:parent; anchors.margins:26; spacing:16
    Rectangle { width:42; height:42; radius:10; color:"#b94a48"; Text { anchors.centerIn:parent; text:"!"; color:"#ffffff"; font.bold:true; font.pixelSize:32 } }
    ColumnLayout { LabelText { text:tr.warning_title; font.bold:true; font.pixelSize:25; color:win.tone("#f3b8ab","#9d2926") } LabelText { text:tr.warning_sub; color:win.tone("#8299a5","#61756a"); font.pixelSize:12 } }
   }
  }
  contentItem: ColumnLayout { spacing:20
   LabelText { text:s.warningText; wrapMode:Text.Wrap; Layout.fillWidth:true; font.pixelSize:15; lineHeight:1.55 }
   CheckBox { id:suppressWarning; objectName:"suppressRiskWarning"; text:tr.suppress_warning }
  }
  footer: Item { implicitHeight:78
   RowLayout { anchors.fill:parent; anchors.margins:20
    ActionButton { objectName:"declineRisk"; text:tr.decline_risk; onClicked:backend.requestExit() }
    Item { Layout.fillWidth:true }
    Choice { objectName:"warningLanguage"; implicitWidth:160; labels:[tr.language_system,"中文","English"]; currentIndex:s.language === "en" ? 2 : s.language === "zh" ? 1 : 0; onActivated: backend.setLanguage(["system","zh","en"][currentIndex]) }
    ActionButton { objectName:"acceptRisk"; text:tr.accept_risk; onClicked:backend.acceptRisk(suppressWarning.checked) }
   }
  }
 }

}







