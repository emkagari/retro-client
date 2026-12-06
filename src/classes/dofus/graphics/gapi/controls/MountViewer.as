class dofus.graphics.gapi.controls.MountViewer extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _btnAncestors;
   var _btnEnergy;
   var _btnPregnant;
   var _btnReproductions;
   var _btnTabCapacities;
   var _btnTabEffects;
   var _btnTabGeneral;
   var _btnTabStats;
   var _btnTired;
   var _btnXP;
   var _lblEnergy;
   var _lblLevel;
   var _lblModel;
   var _lblMountableValue;
   var _lblPregnant;
   var _lblSexValue;
   var _lblXP;
   var _ldrMaturity;
   var _ldrSprite;
   var _mcPlacer;
   var _mcTabViewer;
   var _oMount;
   var _pbEnergy;
   var _pbReproductions;
   var _pbTired;
   var _pbXP;
   var addToQueue;
   var api;
   var attachMovie;
   var getNextHighestDepth;
   var initialized;
   var unloadThis;
   static var CLASS_NAME = "MountViewer";
   var _sCurrentTab = "General";
   function MountViewer()
   {
      super();
   }
   function set mount(oMount)
   {
      this._oMount = oMount;
      if(this.initialized)
      {
         this.updateData();
         if(this._mcTabViewer != undefined)
         {
            this._mcTabViewer.mount = oMount;
         }
      }
   }
   function get mount()
   {
      return this._oMount;
   }
   function get currentTab()
   {
      return this._sCurrentTab;
   }
   function set currentTab(sTab)
   {
      this._sCurrentTab = sTab;
   }
   function setCurrentTab(sNewTab)
   {
      if(sNewTab == undefined)
      {
         sNewTab = this._sCurrentTab;
      }
      var _loc3_ = this["_btnTab" + this._sCurrentTab];
      var _loc4_ = this["_btnTab" + sNewTab];
      _loc3_.selected = true;
      _loc3_.enabled = true;
      _loc4_.selected = false;
      _loc4_.enabled = false;
      this._sCurrentTab = sNewTab;
      this.updateCurrentTabInformations();
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.controls.MountViewer.CLASS_NAME);
   }
   function callClose()
   {
      this.unloadThis();
      return true;
   }
   function createChildren()
   {
      this.addToQueue({object:this,method:this.initTexts});
      this.addToQueue({object:this,method:this.addListeners});
      this.addToQueue({object:this,method:this.updateData});
      this.addToQueue({object:this,method:this.setCurrentTab});
      this.addToQueue({object:this,method:this.initIcons});
   }
   function addListeners()
   {
      this._btnPregnant.addEventListener("over",this);
      this._btnPregnant.addEventListener("out",this);
      this._btnTabGeneral.addEventListener("click",this);
      this._btnTabStats.addEventListener("click",this);
      this._btnTabCapacities.addEventListener("click",this);
      this._btnTabEffects.addEventListener("click",this);
      this._btnAncestors.addEventListener("click",this);
      this._btnAncestors.addEventListener("over",this);
      this._btnAncestors.addEventListener("out",this);
      this._btnXP.addEventListener("over",this);
      this._btnXP.addEventListener("out",this);
      this._btnEnergy.addEventListener("over",this);
      this._btnEnergy.addEventListener("out",this);
      this._btnTired.addEventListener("over",this);
      this._btnTired.addEventListener("out",this);
      this._btnReproductions.addEventListener("over",this);
      this._btnReproductions.addEventListener("out",this);
      this._lblPregnant.addEventListener("over",this);
      this._lblPregnant.addEventListener("out",this);
   }
   function initTexts()
   {
      this._lblXP.text = this.api.lang.getText("EXPERIMENT");
      this._lblModel.text = this.api.lang.getText("TYPE");
      this._lblEnergy.text = this.api.lang.getText("ENERGY");
      this._lblSexValue.text = this.api.lang.getText("TIRE");
      this._btnTabGeneral.label = this.api.lang.getText("OPTIONS_GENERAL");
      this._btnTabStats.label = this.api.lang.getText("STATS");
      this._btnTabCapacities.label = this.api.lang.getText("CAPACITIES");
      this._btnTabEffects.label = this.api.lang.getText("EFFECTS");
   }
   function updateData()
   {
      var _loc2_;
      var _loc3_;
      if(this._oMount != undefined)
      {
         this._ldrSprite.colors = [this._oMount.color1,this._oMount.color2,this._oMount.color3];
         this._ldrSprite.contentPath = this._oMount.gfxID;
         this._oMount.level = this._oMount.level;
         this._lblLevel.text = this.api.lang.getText("LEVEL") + " " + String(this._oMount.level);
         this._pbXP.minimum = this._oMount.xpMin;
         this._pbXP.maximum = this._oMount.xpMax;
         this._pbXP.value = this._oMount.xp;
         this._pbEnergy.maximum = this._oMount.energyMax;
         this._pbEnergy.value = this._oMount.energy;
         this._pbTired.maximum = this._oMount.tiredMax;
         this._pbTired.value = this._oMount.tired;
         this._pbReproductions.maximum = this._oMount.reprodMax <= -1 ? 0 : this._oMount.reprodMax;
         this._pbReproductions.value = this._oMount.reprodMax <= -1 ? 0 : this._oMount.reprod;
         this.refreshBarColorFromValue(this._pbEnergy,this._oMount.energy,this._oMount.energyMax);
         this._lblMountableValue.text = this._oMount.modelName;
         this._lblPregnant.enableOverEvents = false;
         _loc2_ = this._oMount.fecondation > 0;
         if(_loc2_)
         {
            this._lblPregnant._visible = true;
            this._btnPregnant._visible = true;
            this._lblPregnant.enableOverEvents = true;
            this._btnPregnant.icon = "Oeuf";
            this._lblPregnant.styleName = "RedLeftMediumBoldLabel";
            this._lblPregnant.text = this.api.lang.getText("PREGNANT_SINCE_SMALL",[this._oMount.fecondation]);
            this._lblPregnant._x = 105;
            this._btnReproductions._visible = true;
            this._pbReproductions._visible = true;
         }
         else if(this._oMount.fecondable)
         {
            this._lblPregnant._visible = true;
            this._btnPregnant._visible = false;
            this._lblPregnant.styleName = "GreenLeftMediumBoldLabel";
            this._lblPregnant.text = this.api.lang.getText("FECONDABLE");
            this._lblPregnant._x = 90;
            this._btnReproductions._visible = true;
            this._pbReproductions._visible = true;
         }
         else if(this._oMount.reprod >= this._oMount.reprodMax)
         {
            this._btnPregnant._visible = false;
            this._lblPregnant._visible = true;
            this._lblPregnant.styleName = "RedLeftMediumBoldLabel";
            this._lblPregnant.text = this.api.lang.getText("STERILE");
            this._lblPregnant._x = 90;
            _loc3_ = this._oMount.reprod > -1;
            this._btnReproductions._visible = _loc3_;
            this._pbReproductions._visible = _loc3_;
         }
         else if(this._oMount.reprod == -1)
         {
            this._btnPregnant._visible = false;
            this._lblPregnant._visible = true;
            this._lblPregnant.styleName = "RedLeftMediumBoldLabel";
            this._lblPregnant.text = this.api.lang.getText("CASTRATED");
            this._lblPregnant._x = 90;
            this._btnReproductions._visible = false;
            this._pbReproductions._visible = false;
         }
         else
         {
            this._btnPregnant._visible = false;
            this._lblPregnant._visible = true;
            this._lblPregnant.styleName = "BrownLeftMediumBoldLabel";
            this._lblPregnant.text = this.api.lang.getText("REPRODUCTIONS");
            this._lblPregnant._x = 90;
            this._btnReproductions._visible = true;
            this._pbReproductions._visible = true;
         }
      }
   }
   function updateCurrentTabInformations()
   {
      this._mcTabViewer.removeMovieClip();
      switch(this._sCurrentTab)
      {
         case "General":
            this.attachMovie("MountViewerGeneral","_mcTabViewer",this.getNextHighestDepth(),{_x:this._mcPlacer._x,_y:this._mcPlacer._y,mount:this._oMount});
            break;
         case "Stats":
            this.attachMovie("MountViewerStats","_mcTabViewer",this.getNextHighestDepth(),{_x:this._mcPlacer._x,_y:this._mcPlacer._y,mount:this._oMount});
            break;
         case "Capacities":
            this.attachMovie("MountViewerCapacities","_mcTabViewer",this.getNextHighestDepth(),{_x:this._mcPlacer._x,_y:this._mcPlacer._y,mount:this._oMount});
            break;
         case "Effects":
            this.attachMovie("MountViewerEffects","_mcTabViewer",this.getNextHighestDepth(),{_x:this._mcPlacer._x,_y:this._mcPlacer._y,mount:this._oMount});
         default:
            return;
      }
   }
   function initIcons()
   {
      this._ldrMaturity.contentPath = dofus.Constants.SMILEYS_ICONS_PATH + "94.swf";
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
   function click(oEvent)
   {
      switch(oEvent.target)
      {
         case this._btnAncestors:
            this.api.ui.loadUIComponent("MountAncestorsViewer","MountAncestorsViewer",{mount:this._oMount});
            return;
         case this._btnTabGeneral:
            this.setCurrentTab("General");
            return;
         case this._btnTabStats:
            this.setCurrentTab("Stats");
            return;
         case this._btnTabCapacities:
            this.setCurrentTab("Capacities");
            return;
         case this._btnTabEffects:
            this.setCurrentTab("Effects");
            return;
         default:
            this.setCurrentTab(oEvent.target._name.substr(7));
            return;
      }
   }
   function over(oEvent)
   {
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      var _loc10_;
      var _loc11_;
      var _loc12_;
      var _loc13_;
      switch(oEvent.target)
      {
         case this._btnAncestors:
            this.api.ui.showTooltip(this.api.lang.getText("MOUNT_ANCESTORS"));
            break;
         case this._btnPregnant:
         case this._lblPregnant:
            if(this._oMount.fecondation > 0)
            {
               this.api.ui.showTooltip(ank.utils.PatternDecoder.combine(this.api.lang.getText("PREGNANT_SINCE",[this._oMount.fecondation]),null,this._oMount.fecondation < 2));
            }
            break;
         case this._btnXP:
            _loc4_ = new ank.utils.ExtendedString(this._oMount.xp).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc5_ = new ank.utils.ExtendedString(this._oMount.xpMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc6_ = (this._oMount.xpMax <= this._oMount.xpMin ? 0 : Math.round(100 * (this._oMount.xp - this._oMount.xpMin) / (this._oMount.xpMax - this._oMount.xpMin))) + "%";
            this.api.ui.showTooltip(_loc4_ + " / " + _loc5_ + " (" + _loc6_ + ")");
            break;
         case this._btnEnergy:
            _loc7_ = new ank.utils.ExtendedString(this._oMount.energy).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc8_ = new ank.utils.ExtendedString(this._oMount.energyMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc9_ = (this._oMount.energyMax <= 0 ? 0 : Math.round(100 * this._oMount.energy / this._oMount.energyMax)) + "%";
            this.api.ui.showTooltip(_loc7_ + " / " + _loc8_ + " (" + _loc9_ + ")");
            break;
         case this._btnTired:
            _loc10_ = new ank.utils.ExtendedString(this._oMount.tired).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            _loc11_ = new ank.utils.ExtendedString(this._oMount.tiredMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
            this.api.ui.showTooltip(_loc10_ + " / " + _loc11_);
            break;
         case this._btnReproductions:
            if(this._oMount.reprodMax > -1)
            {
               _loc12_ = new ank.utils.ExtendedString(this._oMount.reprod).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
               _loc13_ = new ank.utils.ExtendedString(this._oMount.reprodMax).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
               this.api.ui.showTooltip(this.api.lang.getText("REPRODUCTIONS") + ": " + _loc12_ + " / " + _loc13_);
            }
            else
            {
               this.api.ui.showTooltip(this.api.lang.getText("REPRODUCTIONS") + ": " + this.api.lang.getText("UNLIMITED_WORD"));
            }
         default:
            return;
      }
   }
   function out(oEvent)
   {
      this.api.ui.hideTooltip();
   }
}
