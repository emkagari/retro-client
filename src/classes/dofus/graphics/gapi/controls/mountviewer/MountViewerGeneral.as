class dofus.graphics.gapi.controls.mountviewer.MountViewerGeneral extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _lblName;
   var _lblNameValue;
   var _lblSerenity;
   var _lblSex;
   var _lblTired;
   var _lblWild;
   var _ldrAgressivity;
   var _ldrEnergy;
   var _oMount;
   var addToQueue;
   var api;
   var initialized;
   function MountViewerGeneral()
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
   }
   function addListeners()
   {
      this._oMount.addEventListener("nameChanged",this);
   }
   function initTexts()
   {
      this._lblName.text = this.api.lang.getText("NAME_BIG");
      this._lblTired.text = this.api.lang.getText("CREATE_SEX");
      this._lblSerenity.text = this.api.lang.getText("MOUNTABLE");
      this._ldrAgressivity.text = this.api.lang.getText("WILD");
   }
   function initData()
   {
      this._lblNameValue.text = this._oMount.name;
      this._lblWild.text = !this._oMount.sex ? this.api.lang.getText("ANIMAL_MEN") : this.api.lang.getText("ANIMAL_WOMEN");
      this._lblSex.text = !this._oMount.mountable ? this.api.lang.getText("NO") : this.api.lang.getText("YES");
      this._ldrEnergy.text = !this._oMount.wild ? this.api.lang.getText("NO") : this.api.lang.getText("YES");
   }
   function nameChanged(oEvent_)
   {
      this._lblNameValue.text = oEvent_.name;
   }
}
