class dofus.graphics.gapi.controls.EquippedMountViewer extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _btnDissociate;
   var _btnFeed;
   var _ctrItem;
   var _lblEnergyTitle;
   var _lblLevel;
   var _lblXplTitle;
   var _oMount;
   var _pbEnergy;
   var addToQueue;
   var gapi;
   static var CLASS_NAME = "EquippedMountViewer";
   function EquippedMountViewer()
   {
      super();
   }
   function set mount(oMount)
   {
      this._oMount = oMount;
      this.updateData();
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.controls.EquippedMountViewer.CLASS_NAME);
   }
   function createChildren()
   {
      this.addToQueue({object:this,method:this.initTexts});
      this.addToQueue({object:this,method:this.updateData});
      this.addToQueue({object:this,method:this.addListeners});
   }
   function addListeners()
   {
      this._pbEnergy.addEventListener("over",this);
      this._pbEnergy.addEventListener("out",this);
      this._btnFeed.addEventListener("click",this);
      this._btnDissociate.addEventListener("click",this);
      this._ctrItem.addEventListener("onContentLoaded",this);
   }
   function initTexts()
   {
      this._lblXplTitle.text = this.api.lang.getText("LEVEL");
      this._lblEnergyTitle.text = this.api.lang.getText("ENERGY");
      this._btnDissociate.label = this.api.lang.getText("DISSOCIATE");
      this._btnFeed.label = this.api.lang.getText("FEED_WORD");
      this._pbEnergy.minimum = 0;
      this._ctrItem.highlightRenderer = !dofus.Constants.TRIPLEFRAMERATE ? "UI_InventoryContainerHighlight" : "UI_InventoryContainerHighlight_TripleFramerate";
   }
   function updateData()
   {
      this.updateMountSprite();
      this._lblLevel.text = String(this._oMount.level);
      this._pbEnergy.value = this._oMount.energy;
      this._pbEnergy.maximum = this._oMount.energyMax;
      this._btnFeed.enabled = this._oMount.energy < this._oMount.energyMax;
      this._btnDissociate.enabled = this._oMount.hasHarness;
   }
   function updateMountSprite()
   {
      if(this._oMount != undefined)
      {
         this._ctrItem.contentData = this._oMount;
      }
   }
   function click(oEvent_)
   {
      switch(oEvent_.target)
      {
         case this._btnFeed:
            this.api.ui.loadUIComponent("ChooseFeed","ChooseFeed",{itemsType:["isFoodForMount"],item:this._oMount});
            break;
         case this._btnDissociate:
            if(this._oMount.hasHarness)
            {
               this.api.network.Items.movement(this._oMount.harnessItem.ID,-1);
            }
         default:
            return;
      }
   }
   function over(oEvent_)
   {
      this.gapi.showTooltip(new ank.utils.ExtendedString(this._pbEnergy.value).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + " / " + new ank.utils.ExtendedString(this._pbEnergy.maximum).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3));
   }
   function out(oEvent_)
   {
      this.gapi.hideTooltip();
   }
   function onContentLoaded(oEvent_)
   {
      var ref = this;
      oEvent_.content.applyRideColor = function(mc_, nStringCourseColor)
      {
         dofus.managers.ColorsManager.getInstance().applyColorFromObject(mc_,nStringCourseColor,ref._oMount);
      };
   }
}
