import sys,pathlib,re,unittest
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/'src'))
import i18n
SRC=pathlib.Path(__file__).resolve().parents[1]/'src'
class Tests(unittest.TestCase):
 def tearDown(self):i18n.set_language('zh')
 def test_every_entry_has_both_languages_and_matching_placeholders(self):
  for key,(zh,en) in i18n.STRINGS.items():
   self.assertTrue(zh and en,key)
   self.assertEqual(sorted(re.findall(r'%\d',zh)),sorted(re.findall(r'%\d',en)),key)
 def test_every_key_used_in_code_exists(self):
  for f in list(SRC.glob('*.py'))+list(SRC.glob('*.qml')):
   for key in re.findall(r"\b(?:tr|canon)\('(\w+)'",f.read_text(encoding='utf-8'))+re.findall(r'\btr\.(\w+)',f.read_text(encoding='utf-8')):
    self.assertIn(key,i18n.STRINGS,f'{f.name}: {key}')
 def test_no_chinese_left_outside_the_table(self):
  allowed={'中文'}  # the language's own name in the language menu
  for f in list(SRC.glob('*.py'))+list(SRC.glob('*.qml')):
   if f.name=='i18n.py':continue
   found=set(re.findall(r'[一-鿿]+',f.read_text(encoding='utf-8')))-allowed
   self.assertFalse(found,f'{f.name}: {found}')
 def test_tr_and_stored_history_text(self):
  i18n.set_language('en')
  self.assertEqual(i18n.tr('hint_active',60,90),'Active: 60%–90%')
  self.assertEqual(i18n.canon('ev_ac_off'),'断开外接电源')
  self.assertEqual(i18n.localize('实验性电量计功率，未外部校准；功率未知：硬件未就绪'.replace('硬件未就绪','x')),'experimental fuel gauge power, not externally calibrated; power unknown: x')
  i18n.set_language('zh');self.assertEqual(i18n.localize('断开外接电源'),'断开外接电源')
if __name__=='__main__':unittest.main()
