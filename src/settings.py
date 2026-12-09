from pathlib import Path
import json,uuid,os
from i18n import tr,LANGUAGES
DEFAULTS={'enabled':False,'low':65,'high':80,'logLevel':2,'hours':72,'startup':False,'theme':'system','warningDismissed':False,'monitorEnabled':True,'monitorBackground':True,'monitorSource':'windows','language':'system'}
def valid_range(low,high):
 return type(low)==int and type(high)==int and 0<=low<high<=100 and high-low>=10

def validate_settings(c):
 if not valid_range(c['low'],c['high']):raise ValueError(tr('e_gap'))
 if any(type(c[k])!=bool for k in ('enabled','startup','warningDismissed','monitorEnabled','monitorBackground')):raise ValueError(tr('e_switches'))
 if type(c['logLevel'])!=int or c['logLevel'] not in (0,1,2):raise ValueError(tr('e_log_level'))
 if type(c['hours'])!=int or not 1<=c['hours']<=720:raise ValueError(tr('e_log_hours'))
 if c['monitorSource'] not in ('windows','ec'):raise ValueError(tr('e_power_source'))
 if c['theme'] not in ('system','dark','light'):raise ValueError(tr('e_theme_setting'))
 if c['language'] not in LANGUAGES:raise ValueError(tr('e_language_setting'))

def choose_log_directory(install_dir,fallback,mock=False):
 preferred=Path(install_dir)/('logs-demo' if mock else 'logs')
 try:
  preferred.mkdir(parents=True,exist_ok=True)
  probe=preferred/('.write-check-'+uuid.uuid4().hex)
  with probe.open('xb') as f:f.write(b'')
  probe.unlink()
  return preferred,''
 except OSError as e:
  fallback=Path(fallback)/'logs';fallback.mkdir(parents=True,exist_ok=True)
  return fallback,tr('log_fallback',fallback,e)
