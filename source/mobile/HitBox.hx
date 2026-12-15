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
    
    var laneY = 0;
    var laneHeight = FlxG.height;
    var laneWidth = Std.int(FlxG.width / 4);
    var dodgeColor = FlxG.save.data.gagbox ? '0x8367F3' : '0xFFD700';
    if (FlxG.save.data.dodgeon) {
      var dodgeHeight = Std.int(FlxG.height / 4);
      if (FlxG.save.data.updodge) {
        add(buttonDodge = createHitbox(0, 0, FlxG.width, dodgeHeight, dodgeColor));
        laneY = dodgeHeight;
        laneHeight -= dodgeHeight;
      } else {
      laneHeight -= dodgeHeight;
        add(buttonDodge = createHitbox(0, laneHeight, FlxG.width, dodgeHeight, dodgeColor));
      }
    } else {
      buttonDodge = null;
    }
    add(buttonLeft = createHitbox(0, laneY, laneWidth, laneHeight, (FlxG.save.data.gagbox ? '0x8367F3' : '0xC24B99')));
    add(buttonDown = createHitbox(laneWidth, laneY, laneWidth, laneHeight, (FlxG.save.data.gagbox ? '0x8367F3' : '0x00FFFF')));
    add(buttonUp = createHitbox(laneWidth * 2, laneY, laneWidth, laneHeight, (FlxG.save.data.gagbox ? '0x8367F3' : '0x12FA05')));
    add(buttonRight = createHitbox(laneWidth * 3, laneY, FlxG.width - laneWidth * 3, laneHeight, (FlxG.save.data.gagbox ? '0x8367F3' : '0xF9393F')));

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