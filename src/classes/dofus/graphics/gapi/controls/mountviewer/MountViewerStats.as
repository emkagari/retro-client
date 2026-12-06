class dofus.graphics.gapi.controls.mountviewer.MountViewerStats extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _alpha;
   var _lblLove;
   var _lblLoveValue;
   var _lblMaturity;
   var _lblMaturityValue;
   var _lblMountable;
   var _lblSerenityValue;
   var _lblStamina;
   var _lblStaminaValue;
   var _lblWildValue;
   var _ldrLove2;
   var _ldrMaturity2;
   var _ldrSerenity;
   var _ldrStamina;
   var _ldrStamina2;
   var _mcEnergy;
   var _mcLove;
   var _mcMaturity;
   var _mcZone1;
   var _mcZone2;
   var _mcZone3;
   var _oMount;
   var _parent;
   var _pbLove;
   var _pbMaturity;
   var _pbSerenity;
   var _pbStamina;
   var addToQueue;
   var api;
   var initialized;
   function MountViewerStats()
   {
      super();
   }
   function set mount(oMount)
   {
      this._oMount = oMount;
      if(this.initialized)
      {
         this.initData();
      }
   }
   function get mount()
   {
      return this._oMount;
   }
   function init()
   {
      super.init(false);
   }
   function createChildren()
   {
      this.addToQueue({object:this,method:this.initTexts});
      this.addToQueue({object:this,method:this.addListeners});
      this.addToQueue({object:this,method:this.initData});
      this.addToQueue({object:this,method:this.initIcons});
      this._mcZone1._alpha = 0;
      this._mcZone2._alpha = 0;
      this._mcZone3._alpha = 0;
   }
   function addListeners()
   {
      this._lblMaturity.addEventListener("over",this);
      this._lblMaturity.addEventListener("out",this);
      this._lblMaturity.enableOverEvents = true;
      this._lblStamina.addEventListener("over",this);
      this._lblStamina.addEventListener("out",this);
      this._lblStamina.enableOverEvents = true;
      this._lblLove.addEventListener("over",this);
      this._lblLove.addEventListener("out",this);
      this._lblLove.enableOverEvents = true;
      this._pbMaturity.addEventListener("over",this);
      this._pbMaturity.addEventListener("out",this);
      this._pbStamina.addEventListener("over",this);
      this._pbStamina.addEventListener("out",this);
      this._pbLove.addEventListener("over",this);
      this._pbLove.addEventListener("out",this);
      this._pbSerenity.addEventListener("over",this);
      this._pbSerenity.addEventListener("out",this);
      this._mcZone1.onRollOver = function()
      {
         this._alpha = 100;
         this._parent.api.ui.showTooltip(this._parent.api.lang.getText("MOUNT_VIEWER_TOOLTIP_ZONE1"));
      };
      this._mcZone1.onRollOut = function()
      {
         this._alpha = 0;
         this._parent.api.ui.hideTooltip();
      };
      this._mcZone2.onRollOver = function()
      {
         this._alpha = 100;
         this._parent.api.ui.showTooltip(this._parent.api.lang.getText("MOUNT_VIEWER_TOOLTIP_ZONE2"));
      };
      this._mcZone2.onRollOut = function()
      {
         this._alpha = 0;
         this._parent.api.ui.hideTooltip();
      };
      this._mcZone3.onRollOver = function()
      {
         this._alpha = 100;
         this._parent.api.ui.showTooltip(this._parent.api.lang.getText("MOUNT_VIEWER_TOOLTIP_ZONE3"));
      };
      this._mcZone3.onRollOut = function()
      {
         this._alpha = 0;
         this._parent.api.ui.hideTooltip();
      };
   }
   function initTexts()
   {
      this._lblMountable.text = this.api.lang.getText("AGRESSIVITY");
      this._lblWildValue.text = this.api.lang.getText("SERENITY");
      this._lblMaturity.text = this.api.lang.getText("MATURITY");
      this._lblStamina.text = this.api.lang.getText("STAMINA");
      this._lblLove.text = this.api.lang.getText("LOVE");
   }
   function initData()
   {
      this._pbSerenity.minimum = this._oMount.serenityMin;
      this._pbSerenity.maximum = this._oMount.serenityMax;
      this._pbSerenity.value = this._oMount.serenity;
      this._lblSerenityValue.text = new ank.utils.ExtendedString(this._oMount.serenity).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
      this.refreshBarColorFromValue(this._pbSerenity,this._oMount.serenity,dofus.datacenter.Mount.SERENITY_NEUTRAL_RANGE,- dofus.datacenter.Mount.SERENITY_NEUTRAL_RANGE);
      this._pbLove.maximum = this._oMount.loveMax;
      this._pbLove.value = this._oMount.love;
      this._lblLoveValue.text = new ank.utils.ExtendedString(this._oMount.love).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
      this.refreshBarColorFromValue(this._pbLove,this._oMount.love,dofus.datacenter.Mount.STAT_READY_THRESHOLD);
      this._pbMaturity.maximum = this._oMount.maturityMax;
      this._pbMaturity.value = this._oMount.maturity;
      this._lblMaturityValue.text = new ank.utils.ExtendedString(this._oMount.maturity).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
      this.refreshBarColorFromValue(this._pbMaturity,this._oMount.maturity,this._oMount.maturityMax);
      this._pbStamina.maximum = this._oMount.staminaMax;
      this._pbStamina.value = this._oMount.stamina;
      this._lblStaminaValue.text = new ank.utils.ExtendedString(this._oMount.stamina).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
      this.refreshBarColorFromValue(this._pbStamina,this._oMount.stamina,dofus.datacenter.Mount.STAT_READY_THRESHOLD);
   }
   function initIcons()
   {
      this._ldrStamina2.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "98.swf";
      this._ldrLove2.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "99.swf";
      this._ldrMaturity2.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "97.swf";
      this._ldrSerenity.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "97.swf";
      this._mcLove.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "96.swf";
      this._mcMaturity.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "96.swf";
      this._mcEnergy.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "95.swf";
      this._ldrStamina.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "95.swf";
   }
   function refreshBarColorFromValue(pb, nValue_, nHighTreshold, nLowTreshold)
   {
      var _loc6_ = "BrownProgressBar";
      if(nHighTreshold != undefined && (nValue_ != undefined && nValue_ >= nHighTreshold))
      {
         _loc6_ = "GreenProgressBar";
      }
      else if(nLowTreshold != undefined && (nValue_ != undefined && nValue_ < nLowTreshold))
      {
         _loc6_ = "RedProgressBar";
      }
      pb.styleName = _loc6_;
   }
   function over(oEvent_)
   {
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      var _loc10_;
      var _loc11_;
      switch(oEvent_.target)
      {
         case this._lblMaturity:
            this.api.ui.showTooltip(this.api.lang.getText("MOUNT_VIEWER_TOOLTIP_MATURITY"));
            break;
         case this._lblStamina:
            this.api.ui.showTooltip(this.api.lang.getText("MOUNT_VIEWER_TOOLTIP_STAMINA"));
            break;
         case this._lblLove:
            this.api.ui.showTooltip(this.api.lang.getText("MOUNT_VIEWER_TOOLTIP_LOVE"));
            break;
         case this._pbMaturity:
            _loc3_ = new ank.utils.ExtendedString(this._oMount.maturity).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc4_ = new ank.utils.ExtendedString(this._oMount.maturityMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            this.api.ui.showTooltip(_loc3_ + " / " + _loc4_);
            break;
         case this._pbStamina:
            _loc5_ = new ank.utils.ExtendedString(this._oMount.stamina).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc6_ = new ank.utils.ExtendedString(this._oMount.staminaMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            this.api.ui.showTooltip(_loc5_ + " / " + _loc6_);
            break;
         case this._pbSerenity:
            _loc7_ = new ank.utils.ExtendedString(this._oMount.serenityMin).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc8_ = new ank.utils.ExtendedString(this._oMount.serenity).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc9_ = new ank.utils.ExtendedString(this._oMount.serenityMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            this.api.ui.showTooltip(_loc7_ + " / " + _loc8_ + " / " + _loc9_);
            break;
         case this._pbLove:
            _loc10_ = new ank.utils.ExtendedString(this._oMount.love).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc11_ = new ank.utils.ExtendedString(this._oMount.loveMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            this.api.ui.showTooltip(_loc10_ + " / " + _loc11_);
         default:
            return;
      }
   }
   function out(oEvent_)
   {
      this.api.ui.hideTooltip();
   }
}
