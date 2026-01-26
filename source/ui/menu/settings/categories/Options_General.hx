package ui.menu.settings.categories;

import data.language.LanguageManager;
import play.save.Preferences;
import ui.menu.settings.SettingsMenu.CallbackOption;
import ui.menu.settings.SettingsMenu.CheckboxOption;

class Options_General extends SettingsCategory
{
	public override function init()
	{
		var objY = 300;

		var checkbox_cutscenes = new CheckboxOption(400, objY, {
			name: LanguageManager.getTextString('settings_general_cutscenes'),
			description: LanguageManager.getTextString('settings_general_cutscenes_description'),
			callback: function(value:Bool)
			{
				Preferences.cutscenes = value;
			}
		});
		checkbox_cutscenes.setChecked(Preferences.cutscenes, false, true);
		list.push(checkbox_cutscenes);
		add(checkbox_cutscenes);
		
		objY += 100;

		var option_keybinds = new CallbackOption(400, objY, {
			name: LanguageManager.getTextString('settings_general_keybinds'),
			description: LanguageManager.getTextString('settings_general_keybinds_description'),
			callback: function()
			{
				parent.canInteract = false;
				parent.openKeybindsMenu();
			}
		});
		list.push(option_keybinds);
		add(option_keybinds);
	}
	
	override function getName():String
	{
		return LanguageManager.getTextString('settings_category_general');
	}
}
