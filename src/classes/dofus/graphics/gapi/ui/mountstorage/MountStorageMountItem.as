class dofus.graphics.gapi.ui.mountstorage.MountStorageMountItem extends ank.gapi.core.UIBasicComponent
{
   var _lblLevel;
   var _lblName;
   var _ldrIcon;
   var _ldrNewMount;
   var _mcList;
   var _mcSexMan;
   var _mcSexWoman;
   var _oItem;
   var addToQueue;
   function MountStorageMountItem()
   {
      super();
   }
   function set list(mcList)
   {
      this._mcList = mcList;
   }
   function setValue(bUsed, sSuggested, oItem)
   {
      if(bUsed)
      {
         this._oItem = oItem;
         this._lblName.text = oItem.name;
         this._lblLevel.text = String(oItem.level);
         this._ldrNewMount.contentPath = !this._oItem.newBorn ? "" : "OeufCasse";
         this._ldrIcon.contentPath = oItem.iconFile;
         this._mcSexMan._visible = !oItem.sex;
         this._mcSexWoman._visible = !this._mcSexMan._visible;
      }
      else if(this._lblName.text != undefined)
      {
         this._lblName.text = "";
         this._lblLevel.text = "";
         this._ldrIcon.contentPath = "";
         this._ldrNewMount.contentPath = "";
         this._mcSexMan._visible = false;
         this._mcSexWoman._visible = false;
      }
   }
   function init()
   {
      super.init(false);
   }
   function createChildren()
   {
      this.addToQueue({object:this,method:this.addListeners});
   }
   function addListeners()
   {
      this._ldrIcon.addEventListener("complete",this);
   }
   function complete(oEvent)
   {
      var ref = this;
      this._ldrIcon.content.applyRideColor = function(mc_, nStringCourseColor)
      {
         dofus.managers.ColorsManager.getInstance().applyColorFromObject(mc_,nStringCourseColor,ref._oItem);
      };
   }
}
