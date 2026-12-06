class dofus.graphics.gapi.ui.ChooseFeed extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _aFiltersType;
   var _bgh;
   var _btnClose;
   var _btnValid;
   var _cgGrid;
   var _eaDataProvider;
   var _itvItemViewer;
   var _lblNoItem;
   var _mcItvIconBg;
   var _oItem;
   var _sStorageRideID;
   var _visible;
   var _winBg;
   var addToQueue;
   var api;
   var gapi;
   var unloadThis;
   static var CLASS_NAME = "ChooseFeed";
   static var INVENTORY_POSITION_RIDE = 16;
   var _nStorageInterface = -1;
   function ChooseFeed()
   {
      super();
   }
   function set item(oData)
   {
      this._oItem = oData;
   }
   function set itemsType(aTypes)
   {
      this._aFiltersType = aTypes;
      if(this._eaDataProvider)
      {
         this.updateData();
      }
   }
   function set storageInterface(nInterface)
   {
      this._nStorageInterface = nInterface;
   }
   function set storageRideID(sRideID)
   {
      this._sStorageRideID = sRideID;
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.ui.ChooseFeed.CLASS_NAME);
   }
   function createChildren()
   {
      this._visible = false;
      this.addToQueue({object:this,method:this.initTexts});
      this.addToQueue({object:this,method:this.addListeners});
      this.addToQueue({object:this,method:this.updateData});
   }
   function addListeners()
   {
      this._btnClose.addEventListener("click",this);
      this._btnValid.addEventListener("click",this);
      this._bgh.addEventListener("click",this);
      this._cgGrid.addEventListener("selectItem",this);
      this._cgGrid.addEventListener("overItem",this);
      this._cgGrid.addEventListener("outItem",this);
      this._cgGrid.addEventListener("dblClickItem",this);
      this._cgGrid.multipleContainerSelectionEnabled = false;
   }
   function initTexts()
   {
      this._btnValid.label = this.api.lang.getText("VALIDATE");
      this._winBg.title = this.api.lang.getText("FEED_ITEM");
      this._lblNoItem.text = this.api.lang.getText("SELECT_ITEM");
   }
   function updateData()
   {
      this._eaDataProvider = this.api.datacenter.Player.Inventory;
      this._itvItemViewer._visible = false;
      this._mcItvIconBg._visible = false;
      var _loc2_ = new ank.utils.ExtendedArray();
      var _loc3_;
      var _loc4_;
      var _loc5_;
      for(var k in this._eaDataProvider)
      {
         _loc3_ = this._eaDataProvider[k];
         if(!(_loc3_.skineable || (_loc3_.isCeremonial || (_loc3_.position != -1 || (!_loc3_.canBeExchange || _loc3_.isLock)))))
         {
            _loc4_ = 0;
            while(_loc4_ < this._aFiltersType.length)
            {
               _loc5_ = this._aFiltersType[_loc4_];
               if(typeof _loc5_ != "string" ? _loc3_.type == _loc5_ : _loc3_[_loc5_])
               {
                  _loc2_.push(_loc3_);
                  break;
               }
               _loc4_ = _loc4_ + 1;
            }
         }
      }
      if(_loc2_.length)
      {
         this._cgGrid.dataProvider = _loc2_;
      }
      else
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("ERROR_NO_FOOD_LIVING_ITEM",[this._oItem.name]),"ERROR_BOX",{name:"noItem",listener:this});
         this.callClose();
      }
      if(!this._visible)
      {
         this._visible = true;
      }
   }
   function callClose()
   {
      this.unloadThis();
      return true;
   }
   function askQuantity(oFoodItem)
   {
      var _loc3_ = this.gapi.loadUIComponent("PopupQuantity","PopupQuantity",{value:oFoodItem.Quantity,max:oFoodItem.Quantity,min:1,params:{oItem:oFoodItem}});
      _loc3_.addEventListener("validate",this);
   }
   function validateFeed(oFoodItem, noConfirm, nQuantity)
   {
      if(!oFoodItem.ID)
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("SELECT_ITEM"),"ERROR_BOX",{name:"noSelection",listener:this});
         return undefined;
      }
      if(nQuantity == undefined)
      {
         if(this._oItem instanceof dofus.datacenter.Mount && oFoodItem.Quantity > 1)
         {
            this.askQuantity(oFoodItem);
            return undefined;
         }
         nQuantity = oFoodItem.Quantity;
      }
      if(!noConfirm)
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("CONFIRM_FOOD_LIVING_ITEM",["x" + nQuantity + " " + oFoodItem.name]),"CAUTION_YESNO",{name:"Confirm",params:{oItem:oFoodItem,quantity:nQuantity},listener:this});
         return undefined;
      }
      if(this._oItem instanceof dofus.datacenter.Mount)
      {
         if(this._nStorageInterface != -1)
         {
            this.api.network.Exchange.feedMount(this._nStorageInterface,this._sStorageRideID,oFoodItem.ID,nQuantity);
         }
         else
         {
            this.api.network.Items.movement(oFoodItem.ID,dofus.graphics.gapi.ui.ChooseFeed.INVENTORY_POSITION_RIDE,oFoodItem.Quantity);
         }
      }
      else if(this._oItem instanceof dofus.datacenter.Item)
      {
         this.api.kernel.SpeakingItemsManager.triggerPrivateEvent(dofus.managers.SpeakingItemsManager.SPEAK_TRIGGER_FEED);
         this.api.network.Items.feed(this._oItem.ID,this._oItem.position,oFoodItem.ID);
      }
      this.callClose();
   }
   function click(oEvent)
   {
      switch(oEvent.target)
      {
         case this._bgh:
         case this._btnClose:
            this.callClose();
            break;
         case this._btnValid:
            this.validateFeed(this._cgGrid.selectedContentData);
         default:
            return;
      }
   }
   function dblClickItem(oEvent)
   {
      this.validateFeed(oEvent.target.contentData);
   }
   function validate(oEvent_)
   {
      if(oEvent_.value <= 0)
      {
         return undefined;
      }
      this.validateFeed(oEvent_.params.oItem,false,Math.min(oEvent_.value,oEvent_.params.oItem.Quantity));
   }
   function selectItem(oEvent)
   {
      this._itvItemViewer.itemData = oEvent.target.contentData;
      this._itvItemViewer._visible = true;
      this._mcItvIconBg._visible = true;
      this._lblNoItem._visible = false;
   }
   function overItem(oEvent)
   {
      this.gapi.showTooltip(oEvent.target.contentData.name,oEvent.target.contentData.style + "ToolTip");
   }
   function outItem(oEvent)
   {
      this.gapi.hideTooltip();
   }
   function yes(oEvent)
   {
      var _loc0_;
      if((_loc0_ = oEvent.target._name) === "AskYesNoConfirm")
      {
         this.validateFeed(oEvent.params.oItem,true,oEvent.params.quantity);
      }
   }
}
