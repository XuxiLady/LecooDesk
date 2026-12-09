import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
ScrollView {
 id:view;clip:true;contentWidth:availableWidth
 property bool dark:false
 property var service
 property var tr:({})
 property var modelState:service ? service.state : ({points:[],events:[],latest:{},now:Date.now(),collecting:false,error:"",enabled:true})
 property double clockNow:Date.now()
 property double anchorNow:clockNow
 property double domainEnd:following ? clockNow : anchorNow
 property double domainStart:domainEnd-86400000
 onFollowingChanged: { if (!following) anchorNow=clockNow }
 property double selectedStart:domainStart+selection.first.value/100*86400000
 property double selectedEnd:domainStart+selection.second.value/100*86400000
 property bool following:true
 property double duration:600000
 property double cursor:0
 property var picked:null
 function tone(a,b){return dark?a:b}
 function timeText(t){return Qt.formatDateTime(new Date(t),"MM-dd hh:mm:ss")}
 function watts(v){return v===null||v===undefined ? "—" : (v>0?"+":"")+Number(v).toFixed(2)+" W"}
 function selectDuration(ms){duration=ms;following=true;selection.first.value=100-ms/864000;selection.second.value=100;cursor=0}
 function updateClock(){clockNow=Date.now();if(following){selection.first.value=100-duration/864000;selection.second.value=100}}
 function pick(t){cursor=t;var nearest=null,d=Infinity;for(var i=0;i<modelState.points.length;i++){var p=modelState.points[i],distance=Math.abs(p.t-t);if(distance<d){nearest=p;d=distance}}picked=t&&d<=75000?nearest:null}
 Component.onCompleted:updateClock()
 Timer { interval:2000;running:view.visible;repeat:true;onTriggered:view.updateClock() }
 Connections { target:view.service;function onChanged(){view.updateClock()} }
 component Caption: Text { color:view.tone("#9db3a6","#61756a");font.family:"Microsoft YaHei UI";font.pixelSize:12;wrapMode:Text.Wrap }
 component Card: Rectangle { radius:18;color:view.tone("#182129","#ffffff");border.color:view.tone("#2a3931","#d6e1d9") }
 ColumnLayout {
  width:view.availableWidth;spacing:12
  RowLayout {
   Layout.fillWidth:true;spacing:12
   Card { Layout.fillWidth:true;implicitHeight:83
    Column { anchors.fill:parent;anchors.margins:15;spacing:5
     Caption{text:view.tr.m_soc}
     Text { text:view.modelState.latest.soc===undefined||view.modelState.latest.soc===null ? "—" : Number(view.modelState.latest.soc).toFixed(0)+"%";font.pixelSize:25;color:view.tone("#c8efd5","#245d39") }
    }
   }
   Card { Layout.fillWidth:true;implicitHeight:83
    Column { anchors.fill:parent;anchors.margins:15;spacing:5
     Caption{text:view.modelState.latest.experimental_ec ? view.tr.m_power_ec : view.tr.m_power_system}
     Text { text:view.watts(view.modelState.latest.power);font.pixelSize:25;color:view.tone("#efbf82","#986026") }
    }
   }
   Card { Layout.fillWidth:true;implicitHeight:83
    Column { anchors.fill:parent;anchors.margins:15;spacing:5
     Caption{text:view.modelState.collecting ? view.tr.m_collecting.arg(view.modelState.interval) : view.tr.m_paused}
     Caption{text:view.modelState.latest.ac===undefined ? view.tr.m_waiting : view.modelState.latest.ac ? view.tr.m_ac : view.tr.m_battery;font.pixelSize:16}
     Caption{text:view.modelState.latest.t ? view.tr.m_updated.arg(Qt.formatTime(new Date(view.modelState.latest.t),"hh:mm:ss")) : ""}
    }
   }
  }
  Caption { Layout.fillWidth:true;text:view.modelState.mock ? view.tr.m_note_demo : view.modelState.latest.experimental_ec ? view.tr.m_note_ec : view.tr.m_note_system }
  Rectangle {
   Layout.fillWidth:true
   implicitHeight:notice.implicitHeight+20
   radius:10
   visible:!!notice.text
   color:view.tone("#382e22","#fff4e5")
   Caption {
    id:notice
    anchors.fill:parent;anchors.margins:10
    text: {
     if (view.modelState.error)
      return view.modelState.error
     var sample = view.modelState.latest
     if (!sample.experimental_ec)
      return sample.quality ? view.tr.m_data_note.arg(sample.quality) : ""
     var messages = []
     if (sample.ec_measurement_error)
      messages.push(view.tr.m_ec_unknown.arg(sample.ec_measurement_error))
     if (sample.windows_quality)
      messages.push(view.tr.m_windows_diag.arg(sample.windows_quality))
     return messages.join("\n")
    }
    color:view.tone("#efbf82","#986026")
   }
  }
  RowLayout { visible:!!view.modelState.error;Caption{text:view.tr.m_fault_note} Button{text:view.tr.m_retry;onClicked:view.service.retry()} }
  RowLayout {
   Repeater { model:[view.tr.m_10min,view.tr.m_1h,view.tr.m_6h,view.tr.m_24h]
    Button {required property int index;required property string modelData;text:modelData;flat:true;onClicked:view.selectDuration([600000,3600000,21600000,86400000][index])}
   }
   Item {Layout.fillWidth:true}
   CheckBox {text:view.tr.m_follow;checked:view.following;onClicked:{view.following=checked;if(checked)view.selectDuration(view.selectedEnd-view.selectedStart)}}
  }
  Card { Layout.fillWidth:true;implicitHeight:576
   ColumnLayout {anchors.fill:parent;anchors.margins:14;spacing:4
    Caption{text:view.tr.m_soc_axis;color:view.tone("#99dcb0","#35764b")}
    TrendPlot {objectName:"socPlot";noDataText:view.tr.plot_no_data;demoQuality:view.tr.q_demo;Layout.fillWidth:true;Layout.preferredHeight:125;points:view.modelState.points;events:view.modelState.events;startTime:view.selectedStart;endTime:view.selectedEnd;dark:view.dark;cursorTime:view.cursor;onHovered:function(t){view.pick(t)} }
    Caption{text:view.tr.m_power_axis;color:view.tone("#efbf82","#986026")}
    TrendPlot {objectName:"powerPlot";noDataText:view.tr.plot_no_data;demoQuality:view.tr.q_demo;Layout.fillWidth:true;Layout.preferredHeight:160;power:true;points:view.modelState.points;events:view.modelState.events;startTime:view.selectedStart;endTime:view.selectedEnd;dark:view.dark;cursorTime:view.cursor;onHovered:function(t){view.pick(t)} }
    Caption {Layout.fillWidth:true;Layout.preferredHeight:47;text:view.cursor ? (view.picked ? view.timeText(view.picked.t)+"  ·  "+(view.picked.soc===null?"—":Number(view.picked.soc).toFixed(1)+"%")+"  ·  "+view.watts(view.picked.power)+"  ·  "+(view.picked.aggregate?view.tr.m_aggregate:view.tr.m_raw)+(view.picked.quality?"\n"+view.picked.quality:"") : view.tr.m_no_sample) : view.tr.m_hover}
    Caption{text:view.timeText(view.selectedStart)+" — "+view.timeText(view.selectedEnd);Layout.fillWidth:true}
    TrendPlot {Layout.fillWidth:true;Layout.preferredHeight:35;compact:true;points:view.modelState.points;startTime:view.domainStart;endTime:view.domainEnd;dark:view.dark}
    EdgeRangeSlider {
     id:selection
     objectName:"historyRange"
     Layout.fillWidth:true
     from:0; to:100
     first.value:100-600000/864000; second.value:100
     minimumGap:0.14
     panEnabled:true
     trackColor:view.tone("#34483c","#d5e1d8")
     rangeColor:view.tone("#80bd98","#68a77d")
     leftColor:view.tone("#c8efd5","#ffffff")
     rightColor:view.tone("#efbf82","#ffffff")
     leftBorder:"#68a77d"
     rightBorder:"#b8752e"
     onEdited:{ view.following=false; view.cursor=0 }
    }
    RowLayout {Button{text:view.tr.m_pan_left;flat:true;onClicked:{view.following=false;var delta=Math.min(selection.first.value,(selection.second.value-selection.first.value)/2);selection.first.value-=delta;selection.second.value-=delta}} Item{Layout.fillWidth:true} Caption{text:view.tr.m_pan_hint} Item{Layout.fillWidth:true} Button{text:view.tr.m_pan_right;flat:true;onClicked:{view.following=false;var delta=Math.min(100-selection.second.value,(selection.second.value-selection.first.value)/2);selection.second.value+=delta;selection.first.value+=delta}}}
   }
  }
  Caption {Layout.fillWidth:true;text:view.tr.m_retention}
  Item {Layout.preferredHeight:8}
 }
}
