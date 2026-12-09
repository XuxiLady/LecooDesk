"""Single string table for every user-facing text, Chinese and English side by side.

Each entry is key: (Chinese, English). Placeholders are %1, %2 (QML uses .arg()).
Entries marked "# check" are translation guesses that a fluent speaker should review.

Some texts are stored in the power history database (event names and data-quality
notes). Those are always written in Chinese, so old and new databases stay the same,
and are translated only when shown (see canon() and localize()).
"""
LANGUAGES=('system','zh','en')
STRINGS={
 # Window and navigation
 'window_title':('LecooDesk · 电源工作台','LecooDesk · Power Workbench'),  # check
 'studio_tag':('DEVICE STUDIO / %1','DEVICE STUDIO / %1'),
 'nav_battery':('电池与充电','Battery & Charging'),
 'nav_monitor':('电源监测','Power Monitor'),
 'nav_settings':('偏好设置','Preferences'),
 'nav_help':('使用说明','Guide'),
 'restore_exit':('恢复并退出','Restore & Exit'),
 'mode_demo':('● 演示模式 / 无硬件写入','● Demo mode / no hardware writes'),
 'local_only':('本地运行 · 无遥测','Runs locally · no telemetry'),
 'headline_battery':('让电池，保持从容。','Keep your battery at ease.'),  # check
 'headline_monitor':('看见电池的每次变化。','See every change in your battery.'),
 'headline_settings':('按你的习惯运行。','Run it your way.'),  # check
 'headline_help':('了解运行边界。','Know the limits.'),  # check
 'sub_battery':('为长期插电工作，留一点余量。','Leave some headroom when you work plugged in for long stretches.'),  # check
 'sub_other':('所有设置保存在这台电脑上。','All settings are stored on this computer.'),
 # Battery page
 'current_charge':('当前电量','Current charge'),
 'status_active':('限制已生效 · 阈值已读回校验','Limit active · thresholds verified by read-back'),
 'status_pending':('期望已启用 · 当前未生效','Turned on · not active yet'),
 'status_off':('限制未启用 · 使用系统默认充电策略','Limit off · using the system default charging'),
 'charge_range':('充电区间','Charging range'),
 'start_charge':('开始充电  %1%','Start charging  %1%'),
 'stop_charge':('停止充电  %1%','Stop charging  %1%'),
 'hint_dirty_active':('当前生效：%1%–%2%；新范围待应用','Active: %1%–%2%; new range not applied yet'),
 'hint_dirty_off':('新范围待保存；当前未启用限制','New range not saved yet; limit is off'),
 'hint_active':('当前生效：%1%–%2%','Active: %1%–%2%'),
 'hint_saved':('设置已保存；启用限制后生效','Saved; takes effect when the limit is on'),
 'range_apply':('应用区间','Apply range'),
 'range_active':('区间生效','Range active'),
 'range_saved':('区间已存','Range saved'),
 'firmware_note':('固件按阈值控制充电。当前电量高于上限时，本机可能由电池参与供电，功率读数也可能延迟更新。',
  'The firmware controls charging by these thresholds. When the charge is above the upper limit, the battery may help power the laptop, and power readings may update late.'),
 # Preferences page
 'language_title':('语言','Language'),
 'language_desc':('切换后立即生效。','Changes apply right away.'),
 'language_system':('跟随系统','Follow system'),
 'theme_title':('外观主题','Appearance'),
 'theme_desc':('跟随系统会自动响应 Windows 外观变化。','Follow system tracks Windows appearance changes automatically.'),
 'theme_system':('跟随系统','Follow system'),
 'theme_light':('浅色','Light'),
 'theme_dark':('深色','Dark'),
 'monitor_title':('电源数据采集','Power data collection'),
 'monitor_mode':('采集方式','Collection mode'),
 'monitor_background':('后台持续采集','Always, also in background'),
 'monitor_visible':('仅窗口显示时采集','Only while the window is shown'),
 'power_source':('功率来源（重启后生效）','Power source (applies after restart)'),
 'source_windows':('Windows 电池接口','Windows battery interface'),
 'source_ec':('EC 电量计（实验性）','EC fuel gauge (experimental)'),
 'monitor_desc':('默认持续采集：窗口显示时每 2 秒，收起或最小化后每 30 秒。关闭采集后不再查询监测数据，已有历史保留至到期。',
  'By default it samples every 2 seconds while the window is shown and every 30 seconds when it is hidden or minimized. With collection off, nothing is queried; existing history is kept until it expires.'),
 'history_path':('历史库：%1','History database: %1'),
 'startup_title':('登录 Windows 后启动','Start after Windows sign-in'),
 'startup_desc':('从当前程序目录启动。移动程序后请重新启用自启，以更新路径。','Starts from the current program folder. If you move the program, turn this on again to update the path.'),
 'logs_title':('诊断日志','Diagnostic logs'),
 'log_level':('记录级别','Log level'),
 'log_off':('关闭','Off'),
 'log_basic':('简单','Basic'),
 'log_detailed':('详细','Detailed'),
 'log_hours':('仅保留最近（小时）','Keep the last (hours)'),
 'log_path':('保存位置：%1','Location: %1'),
 'open_logs':('打开日志文件夹','Open log folder'),
 'save_logs':('保存日志设置','Save log settings'),
 'logs_note':('默认详细；日志只保存在本机，不自动上传。','Detailed by default. Logs stay on this computer and are never uploaded.'),
 # Guide page and risk dialog
 'warning_banner':('严重警告 · 个人实验性软件','Serious warning · personal experimental software'),
 'help_title':('使用与恢复','Use and recovery'),
 'help_body':('启用限制后保存原阈值并校验写入结果。上下限可以相差 10 个百分点。\n\n'
  '点击窗口关闭按钮会收起到右下角系统托盘，程序及限制仍在运行。点击托盘图标可重新打开；右键选择“恢复原设置并退出”，或使用左侧“恢复并退出”，才会恢复原设置并结束程序。系统托盘不可用时不会隐藏窗口。\n\n'
  '启用偏好会被记忆。异常结束可能留下限制；下次启动在风险确认之后尝试恢复上次记录，再按偏好应用。选择退出警告弹窗不会接触硬件。\n\n'
  '日志默认详细，优先保存在 EXE 所在目录的 logs 文件夹；演示版为 logs-demo。目录不可写时会提示回退位置。旧日志不会自动搬迁，新的日志按小时及大小拆分并按保留时长清理。\n\n'
  '当前仅支持已验证的 N155A、BIOS V1.2、IT5571-07。程序不安装驱动、不刷写固件；需要现有 inpoutx64 驱动和管理员权限。不要与其他 EC 控制工具同时运行。\n\n'
  '开机自启使用当前用户的高权限计划任务。主题默认跟随系统，设置和风险提示偏好仅保存在本机。',
  'When you turn the limit on, the original thresholds are saved and every write is verified. The upper and lower limits can be as little as 10 percentage points apart.\n\n'
  'Closing the window hides it in the system tray at the bottom right; the program and the limit keep running. Click the tray icon to open it again. Only "Restore settings and exit" in the tray menu, or "Restore & Exit" on the left, restores the original settings and quits. If the system tray is not available, the window is not hidden.\n\n'
  'Whether the limit is on is remembered. If the program ends abnormally, the limit may stay in place; on the next start, after you accept the risk warning, it tries to restore the last saved record and then applies your preference. Choosing Exit in the warning dialog never touches the hardware.\n\n'
  'Logs are detailed by default and saved first in the logs folder next to the EXE (logs-demo for the demo build). If that folder is not writable, the fallback location is shown. Old logs are not moved; new logs are split by hour and size and removed after the retention time.\n\n'
  'Only the verified N155A, BIOS V1.2 and IT5571-07 are supported. The program installs no driver and flashes no firmware; it needs the existing inpoutx64 driver and administrator rights. Do not run it together with other EC control tools.\n\n'
  'Start at sign-in uses a high-privilege scheduled task for the current user. The theme follows the system by default; settings and the risk-warning choice are stored only on this computer.'),
 'warning_title':('严重警告','Serious warning'),
 'warning_sub':('继续前，请认真阅读以下风险说明。','Before you continue, please read the following risks carefully.'),
 'warning_text':('LecooDesk 是个人实验性硬件控制软件，未经厂商认证，也未经过广泛机型验证。'
  '作者不能保证功能有效、运行稳定或操作安全。使用本软件可能导致充电异常、系统崩溃、数据丢失，甚至机器或电池损坏；重启不一定能够恢复。'
  '作者不承担因使用本软件产生的损失或责任。请先保存工作并备份重要数据，充分理解风险后谨慎决定是否继续。若不能接受，请立即退出。',
  'LecooDesk is personal, experimental hardware control software. It is not certified by the manufacturer and has not been tested on a wide range of models. '
  'The author cannot guarantee that it works, runs stably or operates safely. Using it may cause abnormal charging, system crashes, data loss, or even damage to the computer or battery; a restart may not fix it. '
  'The author accepts no liability for any loss caused by using this software. Save your work and back up important data first, and decide carefully once you fully understand the risks. If you cannot accept them, exit now.'),
 'suppress_warning':('我已了解风险，下次启动不再显示','I understand the risks; don\'t show this again'),
 'decline_risk':('退出软件','Exit'),
 'accept_risk':('理解风险，继续使用','I understand, continue'),
 # Power monitor page
 'm_soc':('电量','Charge'),
 'm_power_ec':('电池功率 · EC 实验性','Battery power · EC experimental'),
 'm_power_system':('电池功率 · 系统上报','Battery power · system reported'),
 'm_collecting':('采集中 · %1 秒','Sampling · every %1 s'),
 'm_paused':('采集已暂停','Sampling paused'),
 'm_waiting':('等待首次采样','Waiting for first sample'),
 'm_ac':('外接电源在线','On external power'),
 'm_battery':('电池供电','On battery'),
 'm_updated':('%1 更新','Updated %1'),
 'm_note_demo':('演示模式：模拟曲线，不代表实测。','Demo mode: simulated curves, not real measurements.'),
 'm_note_ec':('EC 电量计实验性读数：正值充电、负值放电；未外部校准，不能代表适配器或整机功率。',
  'Experimental EC fuel gauge reading: positive means charging, negative means discharging. It is not externally calibrated and does not represent adapter or whole-system power.'),
 'm_note_system':('正负号仅表示系统上报的充／放电方向，并非实际状态验证。本机停充时曾仍上报约 +34 W；电量下降时也不能据此认定正在充电。',
  'The sign only shows the charge or discharge direction the system reports; it does not confirm the real state. This laptop has reported about +34 W while charging was stopped, so a positive value does not prove it is charging while the charge is falling.'),  # check
 'm_data_note':('数据提示：%1','Data note: %1'),
 'm_ec_unknown':('EC 功率未知：%1','EC power unknown: %1'),
 'm_windows_diag':('Windows 诊断：%1','Windows diagnostics: %1'),
 'm_fault_note':('故障仅暂停监测，不改变充电限制。','A fault only pauses monitoring; it does not change the charge limit.'),
 'm_retry':('重试采集','Retry sampling'),
 'm_10min':('10 分钟','10 min'),
 'm_1h':('1 小时','1 hour'),
 'm_6h':('6 小时','6 hours'),
 'm_24h':('24 小时','24 hours'),
 'm_follow':('跟随最新','Follow latest'),
 'm_soc_axis':('电量 · %','Charge · %'),
 'm_power_axis':('电池功率 · W（历史细线范围为最小值—最大值）','Battery power · W (thin history bars show min–max)'),
 'm_aggregate':('30 秒聚合','30 s average'),
 'm_raw':('原始采样','raw sample'),
 'm_no_sample':('该时段无样本','No sample at this time'),
 'm_hover':('悬停查看同一时刻的数据。虚线表示电源或采样事件；数据中断不连线。','Hover to see both values at the same moment. Dashed lines mark power or sampling events; gaps in the data are not joined.'),
 'm_pan_left':('← 平移','← Pan'),
 'm_pan_right':('平移 →','Pan →'),
 'm_pan_hint':('两端缩放 / 中间平移 · 最小约 2 分钟','Drag the ends to zoom, the middle to pan · minimum about 2 min'),
 'm_retention':('仅保留最近 24 小时。10 分钟内保留原始采样，更早按 30 秒聚合；异常、暂停、休眠及退出期间可能留有空白。',
  'Only the last 24 hours are kept. Raw samples are kept for 10 minutes; older data is averaged into 30-second buckets. Faults, pauses, sleep and exits may leave gaps.'),
 'plot_no_data':('该时间范围暂无有效数据','No valid data in this time range'),
 # Tray
 'tray_show':('显示主界面','Show window'),
 'tray_exit':('恢复原设置并退出','Restore settings and exit'),
 'tray_running_title':('LecooDesk 仍在运行','LecooDesk is still running'),
 'tray_running_body':('窗口已收起到系统托盘。需要退出时，请右键托盘图标并选择“恢复原设置并退出”。','The window is now in the system tray. To quit, right-click the tray icon and choose "Restore settings and exit".'),
 'tray_on':('限制生效','Limit active'),
 'tray_off':('限制未生效','Limit inactive'),
 # Errors and notices shown in the app
 'e_ec_dir':('实验数据目录必须为绝对路径','The experimental data folder must be an absolute path'),
 'e_settings_file':('设置文件无效：%1','Settings file is invalid: %1'),
 'e_theme':('无效主题','Invalid theme'),
 'e_language':('无效语言','Invalid language'),
 'e_threshold_external':('阈值被外部改变。已暂停自动写入，请停止限制或退出。','The thresholds were changed by something else. Automatic writes are paused; turn off the limit or exit.'),
 'e_not_ready':('尚未确认风险，或硬件未就绪','The risk warning is not accepted yet, or the hardware is not ready'),
 'e_gap':('两个阈值必须相差至少 10 个百分点','The two thresholds must be at least 10 percentage points apart'),
 'e_rollback':('设置保存失败，且无法恢复此前区间：%1','Saving the settings failed and the previous range could not be restored: %1'),
 'e_log_options':('日志选项无效','Invalid log options'),
 'e_demo_startup':('演示模式不修改开机任务','Demo mode does not change the startup task'),
 'e_need_exe':('请使用打包后的 EXE 配置自启','Use the packaged EXE to set up start at sign-in'),
 'e_power_source':('功率来源无效','Invalid power source'),
 'e_no_tray':('系统托盘当前不可用，已保留窗口。请使用“恢复并退出”结束程序。','The system tray is not available, so the window stays open. Use "Restore & Exit" to quit.'),
 'e_single_instance':('无法取得单实例锁','Could not get the single-instance lock'),
 'e_switches':('开关设置无效','Invalid on/off setting'),
 'e_log_level':('日志级别无效','Invalid log level'),
 'e_log_hours':('日志保留时长无效','Invalid log retention time'),
 'e_theme_setting':('主题设置无效','Invalid theme setting'),
 'e_language_setting':('语言设置无效','Invalid language setting'),
 'log_fallback':('安装目录不可写，日志已回退到：%1（%2）','The install folder is not writable; logs are saved in: %1 (%2)'),
 'e_recovery':('恢复记录无效','The recovery record is invalid'),
 'e_gap_percent':('上下限间隔必须至少为 10%','The upper and lower limits must be at least 10% apart'),
 'e_changed_by_other':('阈值被其他程序改变，请先停止限制','The thresholds were changed by another program; turn off the limit first'),
 'e_current_invalid':('当前阈值无效，拒绝修改','The current thresholds are invalid; refusing to change them'),
 'e_unsupported':('此版本只支持已验证的 N155A / BIOS V1.2，拒绝访问硬件','This version only supports the verified N155A / BIOS V1.2; hardware access refused'),
 'e_chip':('芯片校验不符，拒绝硬件操作','Chip check failed; hardware access refused'),
 'e_driver_empty':('驱动返回空数据','The driver returned no data'),
 'e_gauge_busy':('电量计缓存更新中，无法取得一致样本','The fuel gauge cache is updating; could not get a consistent sample'),
 'e_voltage':('电池电压缓存超出验证范围','The cached battery voltage is outside the verified range'),
 'e_current':('电流缓存超出实验范围','The cached current is outside the experimental range'),
 'e_readback':('写入读回不一致','Read-back after write did not match'),
 'e_pair':('阈值校验失败','Threshold check failed'),
 'e_history':('历史记录不可用：%1','History is unavailable: %1'),
 'e_event_write':('历史事件写入失败，采集暂停：%1','Writing a history event failed; sampling paused: %1'),
 'e_maintain':('历史维护失败，采集暂停：%1','History maintenance failed; sampling paused: %1'),
 'e_sample':('采集暂停：%1','Sampling paused: %1'),
 'e_budget':('历史数据接近20MB预算，采集已暂停','History data is close to its 20 MB budget; sampling paused'),
 'e_path_length':('电池接口返回的路径长度无效','The battery interface returned an invalid path length'),
 'e_one_battery':('当前监测仅支持单块系统电池','Monitoring currently supports only a single system battery'),
 'e_battery_tag':('电池标识暂不可用','The battery tag is not available yet'),
 'e_no_gauge_data':('尚未取得电量计数据','No fuel gauge data yet'),
 'e_hw_not_ready':('硬件未就绪','Hardware not ready'),
 # Stored in the history database in Chinese; translated only for display
 'ev_resume':('恢复采集','Sampling resumed'),
 'ev_pause':('暂停采集','Sampling paused'),
 'ev_gap':('采样中断 / 系统恢复','Sampling gap / system resumed'),
 'ev_ac_on':('接入外接电源','External power connected'),
 'ev_ac_off':('断开外接电源','External power disconnected'),
 'q_ac_mixed':('电源状态变化','power state changed'),
 'q_no_power':('功率不可用','power unavailable'),
 'q_no_soc':('电量不可用','charge unavailable'),
 'q_offline_charging':('离线却上报充电','reports charging while on battery'),
 'q_flag_conflict':('充放电标志冲突','charge and discharge flags conflict'),
 'q_critical':('系统上报电池严重状态标志（非软件阈值告警）；请结合系统电池诊断核实','the system reports the battery critical flag (not a software threshold alert); check it with the system battery diagnostics'),
 'q_direction':('功率方向与充放电标志不一致，实际充放电状态未确认','power direction does not match the charge flags; actual charge state unconfirmed'),
 'q_demo':('模拟数据','simulated data'),
 'q_ec':('实验性电量计功率，未外部校准','experimental fuel gauge power, not externally calibrated'),
 'q_ec_unknown':('功率未知','power unknown'),
 'q_windows_note':('Windows数据提示','Windows data note'),
}
_STORED=sorted((v for k,v in STRINGS.items() if k.startswith(('ev_','q_'))),key=lambda v:-len(v[0]))
_current='zh'

def resolve(choice):
 if choice in ('zh','en'):return choice
 try:
  from PySide6.QtCore import QLocale
  return 'zh' if QLocale.system().language()==QLocale.Language.Chinese else 'en'
 except Exception:return 'zh'

def set_language(choice):
 global _current
 _current=resolve(choice)
 return _current

def language():return _current

def _fill(text,args):
 for i,a in enumerate(args,1):text=text.replace('%'+str(i),str(a))
 return text

def tr(key,*args):
 """Text in the current language."""
 return _fill(STRINGS[key][0 if _current=='zh' else 1],args)

def canon(key,*args):
 """Chinese text for values written to the history database."""
 return _fill(STRINGS[key][0],args)

def table():
 """All strings in the current language, for QML."""
 i=0 if _current=='zh' else 1
 return {k:v[i] for k,v in STRINGS.items()}

def localize(text):
 """Translate stored Chinese history text for display."""
 if _current=='zh' or not text:return text
 for zh,en in _STORED:text=text.replace(zh,en)
 return text.replace('；','; ').replace('：',': ')
