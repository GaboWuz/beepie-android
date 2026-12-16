package mobile;

import flixel.FlxG;
import flixel.group.FlxSpriteGroup;
import flixel.util.FlxColor;

/**
 * Eu quando FNF'
 * @author Idklool
 */
enum HitboxType {
  DODGE;
  DEFAULT;
} // Depois eu faço (quando for nescessario, ou seja, nunc)

class HitBox extends FlxSpriteGroup
{
  public var buttonLeft:FlxButton;
  public var buttonDown:FlxButton;
  public var buttonUp:FlxButton;
  public var buttonRight:FlxButton;
  public var buttonDodge:FlxButton;
  
  public function new()
  {
    super();

    // eu quando faço um fucking enum para o burro (aka gabo) ir lá e usar FlxSave em vez do enum 🙏 - idklool
    if (FlxG.save.data.dodgeon) { // bleh 2
      if (FlxG.save.data.updodge){ //bleh
        buttonLeft = buttonDown = buttonUp = buttonRight = buttonDodge = new FlxButton(0, 0);
    
        add(buttonLeft = createHitbox(0, FlxG.height / 4 + 4.1, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.99), (FlxG.save.data.gagbox ? '0x8367F3' : '0xC24B99')));
        add(buttonDown = createHitbox(FlxG.width / 4, FlxG.height / 4 + 4.1, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.99), (FlxG.save.data.gagbox ? '0x8367F3' : '0x00FFFF')));
        add(buttonUp = createHitbox(FlxG.width / 2, FlxG.height / 4 + 4.1, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.99), (FlxG.save.data.gagbox ? '0x8367F3' : '0x12FA05')));
        add(buttonRight = createHitbox(FlxG.width * 3 / 4, Std.int(FlxG.height / 4 + 4.1), Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.99), (FlxG.save.data.gagbox ? '0x8367F3' : '0xF9393F')));
        add(buttonDodge = createHitbox(0, 0, FlxG.width, Std.int(FlxG.height / 4 + 4.1), (FlxG.save.data.gagbox ? '0x8367F3' : '0xFFD700')));
      } else {
        buttonLeft = buttonDown = buttonUp = buttonRight = buttonDodge = new FlxButton(0, 0);
    
        add(buttonLeft = createHitbox(0, 0, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.87), (FlxG.save.data.gagbox ? '0x8367F3' : '0xC24B99')));
        add(buttonDown = createHitbox(FlxG.width / 4, 0, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.87), (FlxG.save.data.gagbox ? '0x8367F3' : '0x00FFFF')));
        add(buttonUp = createHitbox(FlxG.width / 2, 0, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.87), (FlxG.save.data.gagbox ? '0x8367F3' : '0x12FA05')));
        add(buttonRight = createHitbox(FlxG.width * 3 / 4, 0, Std.int(FlxG.width / 4), Std.int(FlxG.height / 4 * 2.87), (FlxG.save.data.gagbox ? '0x8367F3' : '0xF9393F')));
        add(buttonDodge = createHitbox(0, FlxG.height / 4 * 2.87, FlxG.width, Std.int(FlxG.height / 4 * 2.87), (FlxG.save.data.gagbox ? '0x8367F3'  :'0xFFD700')));
      }
    } else {
      buttonLeft = buttonDown = buttonUp = buttonRight = new FlxButton(0, 0);

      add(buttonLeft = createHitbox(0, 0, Std.int(FlxG.width / 4), FlxG.height, (FlxG.save.data.gagbox ? '0x8367F3' : '0xC24B99')));
      add(buttonDown = createHitbox(FlxG.width / 4, 0, Std.int(FlxG.width / 4), FlxG.height, (FlxG.save.data.gagbox ? '0x8367F3' : '0x00FFFF')));
      add(buttonUp = createHitbox(FlxG.width / 2, 0, Std.int(FlxG.width / 4), FlxG.height, (FlxG.save.data.gagbox ? '0x8367F3' : '0x12FA05')));
      add(buttonRight = createHitbox(FlxG.width * 3 / 4, 0, Std.int(FlxG.width / 4), FlxG.height, (FlxG.save.data.gagbox ? '0x8367F3' : '0xF9393F')));
    }

    scrollFactor.set();
  }
  
  function createHitbox(x:Float, y:Float, width:Int, height:Int, color:String)
  {
    var button:FlxButton = new FlxButton(x, y);

    button.makeGraphic(width, height, FlxColor.fromString(color));
    button.alpha = 0.001;

    button.onDown.callback = () -> button.alpha = 0.13;

    button.onUp.callback = () -> button.alpha = 0.001;

    button.onOut.callback = button.onUp.callback;

    return button;
  }

  override function destroy()
  {
    super.destroy();

    buttonLeft = buttonDown = buttonUp = buttonRight = buttonDodge = null;
  }
}
