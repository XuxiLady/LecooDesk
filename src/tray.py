from PySide6.QtWidgets import QSystemTrayIcon,QMenu
from PySide6.QtGui import QIcon
from i18n import tr

class TrayManager:
    def __init__(self,app,window,controller,icon_path):
        self.app=app;self.window=window;self.controller=controller
        self.icon=None;self.menu=None;self.notified=False
        controller.showRequested.connect(self.show_window)
        controller.hideRequested.connect(self.hide_window)
        controller.exitRequested.connect(self.quit)
        if not QSystemTrayIcon.isSystemTrayAvailable():
            controller.trayAvailable=False
            return
        self.icon=QSystemTrayIcon(QIcon(str(icon_path)),app)
        self.menu=QMenu()
        self.show_action=self.menu.addAction(tr('tray_show'),self.show_window)
        self.menu.addSeparator()
        self.exit_action=self.menu.addAction(tr('tray_exit'),controller.requestExit)
        self.icon.setContextMenu(self.menu)
        self.icon.activated.connect(self.activated)
        controller.changed.connect(self.refresh)
        self.icon.show();controller.trayAvailable=True;self.refresh()
    def show_window(self):
        self.window.showNormal();self.window.raise_();self.window.requestActivate()
    def hide_window(self):
        if self.icon is None:return
        self.window.hide()
        if not self.notified:
            self.icon.showMessage(tr('tray_running_title'),tr('tray_running_body'))
            self.notified=True
    def activated(self,reason):
        if reason in (QSystemTrayIcon.Trigger,QSystemTrayIcon.DoubleClick):self.show_window()
    def refresh(self):
        if self.icon:
            self.show_action.setText(tr('tray_show'));self.exit_action.setText(tr('tray_exit'))
            text=tr('tray_on') if self.controller.active else tr('tray_off')
            self.icon.setToolTip('LecooDesk · '+text)
    def quit(self):
        if self.icon:self.icon.hide()
        self.app.quit()
