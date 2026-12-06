class dofus.datacenter.Mount extends Object
{
   var _aEffects;
   var _bOwnedByPlayerAccount;
   var _lang;
   var _nChevauchorGfxID;
   var _nPods;
   var _sEffects;
   var _sName;
   var capacities;
   var chevauchorGfxFile;
   var customColor1;
   var customColor2;
   var customColor3;
   var dispatchEvent;
   var energy;
   var energyMax;
   var gfxFile;
   var level;
   var maturity;
   var maturityMax;
   var modelID;
   var newBorn;
   var xp;
   var xpMax;
   static var api;
   static var STAT_READY_THRESHOLD = 7500;
   static var SERENITY_NEUTRAL_RANGE = 2000;
   var _sOwnerName = "-1";
   var _bNewBorn = false;
   function Mount(nModelID, nChevauchorGfxID, bNewBorn)
   {
      super();
      dofus.datacenter.Mount.api = _global.API;
      mx.events.EventDispatcher.initialize(this);
      this.newBorn = bNewBorn;
      this.modelID = nModelID;
      this._lang = _global.API.lang.getMountText(this.modelID);
      this.gfxFile = dofus.Constants.CLIPS_PERSOS_PATH + this._lang.g + ".swf";
      this.useCustomColor = nChevauchorGfxID;
   }
   function set name(value)
   {
      this._sName = value;
      this.dispatchEvent({type:"nameChanged",name:value});
   }
   function get name()
   {
      return this._sName;
   }
   function set pods(value)
   {
      this._nChevauchorGfxID = value;
      this.dispatchEvent({type:"podsChanged",pods:value});
   }
   function get pods()
   {
      return this._nChevauchorGfxID;
   }
   function get label()
   {
      return this._lang.n;
   }
   function get modelName()
   {
      var _loc2_ = this._lang.n;
      var _loc3_;
      if(dofus.Constants.DEBUG)
      {
         _loc3_ = " (" + this.modelID;
         _loc3_ += ")";
         _loc2_ += _loc3_;
      }
      return _loc2_;
   }
   function get iconFile()
   {
      return dofus.Constants.GUILDS_MINI_PATH + this._lang.g + ".swf";
   }
   function set useCustomColor(nID)
   {
      this._nPods = nID;
      this.chevauchorGfxFile = dofus.Constants.CHEVAUCHOR_PATH + nID + ".swf";
   }
   function get useCustomColor()
   {
      return this._nPods;
   }
   function get gfxID()
   {
      return this._lang.g;
   }
   function get isChameleon()
   {
      var _loc2_;
      for(var k in this.capacities)
      {
         _loc2_ = this.capacities[k].data;
         if(_loc2_ == 9)
         {
            return true;
         }
      }
      return false;
   }
   function get hasHarness()
   {
      return dofus.datacenter.Mount.api.datacenter.Player.InventoryByItemPositions.getItemAt(16) != undefined;
   }
   function get harnessItem()
   {
      return dofus.datacenter.Item(dofus.datacenter.Mount.api.datacenter.Player.InventoryByItemPositions.getItemAt(16));
   }
   function get color1()
   {
      if(!_global.isNaN(this.customColor1))
      {
         return this.customColor1;
      }
      return this._lang.c1;
   }
   function get color2()
   {
      if(!_global.isNaN(this.customColor2))
      {
         return this.customColor2;
      }
      return this._lang.c2;
   }
   function get color3()
   {
      if(!_global.isNaN(this.customColor3))
      {
         return this.customColor3;
      }
      return this._lang.c3;
   }
   function get ownerName()
   {
      if(this._sOwnerName == "-1" || this._sOwnerName == -1)
      {
         return dofus.datacenter.Mount.api.lang.getText("UNKNOWN_OWNER");
      }
      return this._sOwnerName;
   }
   function set ownerName(sOwnerName)
   {
      this._sOwnerName = sOwnerName;
   }
   function get isMine()
   {
      return this._bOwnedByPlayerAccount;
   }
   function set isMine(bOwnedByPlayerAccount)
   {
      this._bOwnedByPlayerAccount = bOwnedByPlayerAccount;
   }
   function get mature()
   {
      return this.maturity == this.maturityMax && (this.maturity != undefined && this.maturityMax != undefined);
   }
   function get effects()
   {
      return dofus.datacenter.Item.getItemDescriptionEffects(this._aEffects,undefined,true,false);
   }
   function get cornerIconFile()
   {
      if(this.hasHarness)
      {
         return "Ceremonial";
      }
      return "";
   }
   function setEffects(compressedData)
   {
      this._sEffects = compressedData;
      this._aEffects = [];
      var _loc3_ = compressedData.split(",");
      var _loc4_ = 0;
      var _loc5_;
      while(_loc4_ < _loc3_.length)
      {
         _loc5_ = _loc3_[_loc4_].split("#");
         _loc5_[0] = _global.parseInt(_loc5_[0],16);
         _loc5_[1] = _loc5_[1] != "0" ? _global.parseInt(_loc5_[1],16) : undefined;
         _loc5_[2] = _loc5_[2] != "0" ? _global.parseInt(_loc5_[2],16) : undefined;
         _loc5_[3] = _loc5_[3] != "0" ? _global.parseInt(_loc5_[3],16) : undefined;
         _loc5_[4] = _loc5_[4];
         this._aEffects.push(_loc5_);
         _loc4_ = _loc4_ + 1;
      }
   }
   function get forceReloadOnContainer()
   {
      return true;
   }
   function get style()
   {
      return "";
   }
   function showStatsTooltip(sStyle, sBottomContent)
   {
      var _loc4_ = "<b>" + this.name + "</b>" + " (" + this.modelName + ")" + " - " + dofus.datacenter.Mount.api.lang.getText("LEVEL_SMALL") + " " + this.level + "\n";
      var _loc5_ = "";
      if(this.level < 100)
      {
         _loc5_ += dofus.datacenter.Mount.api.lang.getText("EXPERIMENT") + " : " + new ank.utils.ExtendedString(this.xp).addMiddleChar(dofus.datacenter.Mount.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + " / " + new ank.utils.ExtendedString(this.xpMax).addMiddleChar(dofus.datacenter.Mount.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + "\n";
      }
      _loc5_ += dofus.datacenter.Mount.api.lang.getText("ENERGY") + " : " + new ank.utils.ExtendedString(this.energy).addMiddleChar(dofus.datacenter.Mount.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + " / " + new ank.utils.ExtendedString(this.energyMax).addMiddleChar(dofus.datacenter.Mount.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + "\n";
      var _loc6_ = this.effects;
      var _loc7_ = "";
      var _loc8_ = 0;
      while(_loc8_ < _loc6_.length)
      {
         _loc7_ += "\n" + _loc6_[_loc8_].description;
         _loc8_ = _loc8_ + 1;
      }
      if(sBottomContent != undefined)
      {
         _loc7_ += (_loc7_ == "" ? "\n" : "\n\n") + sBottomContent;
      }
      dofus.datacenter.Mount.api.ui.showTooltip(_loc4_ + "\n" + _loc5_ + _loc7_,sStyle + "ToolTip");
   }
}
