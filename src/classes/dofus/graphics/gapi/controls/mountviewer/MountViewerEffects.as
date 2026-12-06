class dofus.graphics.gapi.controls.mountviewer.MountViewerEffects extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _lstList;
   var _oMount;
   var addToQueue;
   var api;
   var initialized;
   function MountViewerEffects()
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
      this.addToQueue({object:this,method:this.addListeners});
      this.addToQueue({object:this,method:this.initData});
   }
   function addListeners()
   {
      this._lstList.addEventListener("itemRollOver",this);
      this._lstList.addEventListener("itemRollOut",this);
   }
   function initData()
   {
      var _loc2_;
      if(this._oMount.effects.length > 0)
      {
         this._lstList.dataProvider = ank.utils.ExtendedArray(this._oMount.effects);
      }
      else
      {
         _loc2_ = new ank.utils.ExtendedArray();
         _loc2_.push({label:this.api.lang.getText("NONE")});
         this._lstList.dataProvider = _loc2_;
      }
   }
   function itemRollOver(oEvent_)
   {
      var _loc0_;
      if((_loc0_ = oEvent_.target) !== this._lstList)
      {
      }
   }
   function itemRollOut(oEvent_)
   {
      this.api.ui.hideTooltip();
   }
}
