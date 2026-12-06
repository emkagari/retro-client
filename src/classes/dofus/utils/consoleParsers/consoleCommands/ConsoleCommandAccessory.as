class dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory
{
   static var _aOriginal;
   static var _aTemporary;
   static var _oSprite;
   static var INDEX_BY_POSITION = {p1:0,p6:1,p7:2,p8:3,p15:4};
   static var CATEGORIES = {chapeau:{index:1,type:16},cape:{index:2,type:17},familier:{index:3,type:18},bouclier:{index:4,type:82}};
   function ConsoleCommandAccessory()
   {
   }
   static function applyAccessory(oContext, aTmp)
   {
      if(String(aTmp[0]).toLowerCase() == "reset")
      {
         dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.reset(oContext);
         return undefined;
      }
      var _loc4_ = Number(aTmp[0]);
      var _loc5_ = aTmp[1] != undefined ? Number(aTmp[1]) : undefined;
      var _loc6_ = oContext.api.lang.getItemUnicText(_loc4_);
      if(_loc6_ == undefined || _global.isNaN(_loc5_) && aTmp[1] != undefined)
      {
         oContext.showMessage(undefined,"Erreur : " + dofus.utils.consoleParsers.ConsoleCommand.APPLYACCESSORY.help,"DEBUG_LOG");
         return undefined;
      }
      var _loc7_ = oContext.api.lang.getItemTypeText(_loc6_.t).t;
      var _loc8_ = oContext.api.lang.getSlotsFromSuperType(_loc7_);
      var _loc10_ = 0;
      var _loc9_;
      while(_loc10_ < _loc8_.length && _loc9_ == undefined)
      {
         _loc9_ = dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.INDEX_BY_POSITION["p" + _loc8_[_loc10_]];
         _loc10_ = _loc10_ + 1;
      }
      if(_loc9_ == undefined)
      {
         oContext.showMessage(undefined,"Erreur : cet objet n\'est pas visible sur le personnage","DEBUG_LOG");
         return undefined;
      }
      dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.setAccessory(oContext,_loc9_,new dofus.datacenter.Accessory(_loc4_,undefined,_loc5_));
   }
   static function applyAccessoryGfx(oContext, aTmp)
   {
      var _loc4_ = dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.CATEGORIES[String(aTmp[0]).toLowerCase()];
      var _loc5_ = Number(aTmp[1]);
      var _loc6_ = aTmp[2] != undefined ? Number(aTmp[2]) : undefined;
      if(_loc4_ == undefined || (_global.isNaN(_loc5_) || _global.isNaN(_loc6_) && aTmp[2] != undefined))
      {
         oContext.showMessage(undefined,"Erreur : " + dofus.utils.consoleParsers.ConsoleCommand.APPLYACCESSORYGFX.help,"DEBUG_LOG");
         return undefined;
      }
      var _loc7_ = new dofus.datacenter.Accessory(0,_loc4_.type,_loc6_);
      _loc7_._oItemText = {g:_loc5_};
      dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.setAccessory(oContext,_loc4_.index,_loc7_);
   }
   static function setAccessory(oContext, nIndex_, oAccessory)
   {
      var _loc5_ = ank.battlefield.datacenter.Sprite(oContext.api.datacenter.Player.data);
      if(_loc5_ == undefined)
      {
         return undefined;
      }
      if(_loc5_ != dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._oSprite || _loc5_.accessories != dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aTemporary)
      {
         dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._oSprite = _loc5_;
         dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aOriginal = _loc5_.accessories;
         dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aTemporary = dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aOriginal != undefined ? dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aOriginal.slice() : [];
         _loc5_.accessories = dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aTemporary;
      }
      dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aTemporary[nIndex_] = oAccessory;
      dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.refresh(oContext,_loc5_);
   }
   static function reset(oContext)
   {
      var _loc3_ = ank.battlefield.datacenter.Sprite(oContext.api.datacenter.Player.data);
      if(_loc3_ == undefined || (_loc3_ != dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._oSprite || _loc3_.accessories != dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aTemporary))
      {
         return undefined;
      }
      _loc3_.accessories = dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory._aOriginal;
      dofus.utils.consoleParsers.consoleCommands.ConsoleCommandAccessory.refresh(oContext,_loc3_);
   }
   static function refresh(oContext, oSprite)
   {
      if(!oSprite.isInMove)
      {
         oContext.api.gfx.setForcedSpriteAnim(oSprite.id,"static");
      }
   }
}
