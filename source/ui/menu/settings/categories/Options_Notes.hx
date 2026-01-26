package ui.menu.settings.categories;

import data.language.LanguageManager;
import play.save.Preferences;
import ui.menu.settings.SettingsMenu.CallbackOption;
import ui.menu.settings.SettingsMenu.CheckboxOption;

class Options_Notes extends SettingsCategory
{
	public override function init()
	{
		var objY = 300;
		var checkbox_downscroll = new CheckboxOption(400, objY, {
			name: LanguageManager.getTextString('settings_general_downscroll'),
			description: LanguageManager.getTextString('settings_general_downscroll_description'),
			callback: function(value:Bool)
			{
				Preferences.downscroll = value;
			}
		});
		checkbox_downscroll.setChecked(Preferences.downscroll, false, true);
		list.push(checkbox_downscroll);
		add(checkbox_downscroll);

		objY += 100;

		var checkbox_middlescroll = new CheckboxOption(400, objY, {
			name: 'Middlescroll',
			description: 'Centers your notes.',
			callback: function(value:Bool)
			{
				Preferences.middlescroll = value;
			}
		});
		checkbox_middlescroll.setChecked(Preferences.middlescroll, false, true);
		list.push(checkbox_middlescroll);
		add(checkbox_middlescroll);

		objY += 100;

		var checkbox_ghostTapping = new CheckboxOption(400, objY, {
			name: LanguageManager.getTextString('settings_general_ghostTapping'),
			description: LanguageManager.getTextString('settings_general_ghostTapping_description'),
			callback: function(value:Bool)
			{
				Preferences.ghostTapping = value;
			}
		});
		checkbox_ghostTapping.setChecked(Preferences.ghostTapping, false, true);
		list.push(checkbox_ghostTapping);
		add(checkbox_ghostTapping);
	}
	
	override function getName():String
	{
		return 'Notes';
	}
}
