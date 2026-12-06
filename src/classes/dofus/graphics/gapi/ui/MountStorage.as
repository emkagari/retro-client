class dofus.graphics.gapi.ui.MountStorage extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _btnAction;
   var _btnClose;
   var _btnEquip;
   var _btnEquipMount;
   var _btnGiveBack;
   var _btnInventory;
   var _btnInventoryInfos;
   var _btnMountPark;
   var _btnSearchInventory;
   var _btnSearchPark;
   var _btnSearchShed;
   var _btnShed;
   var _cbFilterInventory;
   var _cbFilterPark;
   var _cbFilterShed;
   var _dgInventory;
   var _dgMountPark;
   var _dgShed;
   var _eaInventoryMounts;
   var _eaMount;
   var _eaParkMounts;
   var _lblEquipMountLevel;
   var _lblEquipMountModel;
   var _lblEquipMountName;
   var _lblEquipNoMount;
   var _lblInventoryNoMount;
   var _lblTitle;
   var _ldrSprite;
   var _mcArrowCertificate;
   var _mcArrowEquip;
   var _mcArrowGiveBack;
   var _mcArrowInventory;
   var _mcArrowShed;
   var _mcRectanglePreview;
   var _mvMountViewer;
   var _nActionFrom;
   var _nOverFrom;
   var _nSelectFrom;
   var _oActionMount;
   var _oOverMount;
   var _parent;
   var _sCurrentTab;
   var _tiSearchInventory;
   var _tiSearchPark;
   var _tiSearchShed;
   var _winEquip;
   var _winInventory;
   var _winMountViewer;
   var _winShed;
   var addToQueue;
   var initialized;
   static var CLASS_NAME = "MountStorage";
   static var INVENTORY = 0;
   static var SHED = 1;
   static var MOUNTPARK = 2;
   static var EQUIP = 3;
   static var FILTER_ALL = 0;
   static var FILTER_FECONDABLE = 1;
   static var FILTER_NOT_FECONDABLE = 2;
   static var FILTER_SERENITY_POSITIVE = 3;
   static var FILTER_SERENITY_NEGATIVE = 4;
   static var FILTER_SERENITY_MEDIUM = 5;
   static var FILTER_NEED_LOVE = 6;
   static var FILTER_NEED_STAMINA = 7;
   static var FILTER_NEED_ENERGY = 8;
   static var FILTER_NEED_MATURITY = 9;
   static var FILTER_LOVE_OK = 10;
   static var FILTER_STAMINA_OK = 11;
   static var FILTER_ENERGY_MAX = 12;
   static var FILTER_PREGNANT = 13;
   static var FILTER_NO_NAME = 14;
   static var FILTER_TO_TRAIN = 15;
   static var FILTER_NOT_TIRED = 16;
   static var FILTER_TIRED = 17;
   static var FILTER_STERILE = 18;
   static var FILTER_MOUNTABLE = 19;
   static var FILTER_SPECIAL = 20;
   var _nShedCount = 0;
   var _nShedMax = 0;
   var _nParkCount = 0;
   var _nParkMax = 0;
   var _nCertificateInventory = 0;
   var _nCertificateBank = 0;
   var _nCertificateBigStore = 0;
   var _nCertificateMax = 0;
   var _sSearchShed = "";
   var _sSearchPark = "";
   var _sSearchInventory = "";
   function MountStorage()
   {
      super();
   }
   function set mounts(eaMount)
   {
      this._eaMount.removeEventListener("modelChanged",this);
      this._eaMount = eaMount;
      this._eaMount.addEventListener("modelChanged",this);
      if(this.initialized)
      {
         this.modelChanged({target:this._eaMount});
      }
   }
   function get mounts()
   {
      return this._eaMount;
   }
   function set parkMounts(eaMount)
   {
      this._eaParkMounts.removeEventListener("modelChanged",this);
      this._eaParkMounts = eaMount;
      this._eaParkMounts.addEventListener("modelChanged",this);
      if(this.initialized)
      {
         this.modelChanged({target:this._eaParkMounts});
      }
   }
   function get parkMounts()
   {
      return this._eaParkMounts;
   }
   function set inventoryMounts(eaMount)
   {
      this._eaInventoryMounts.removeEventListener("modelChanged",this);
      this._eaInventoryMounts = eaMount;
      this._eaInventoryMounts.addEventListener("modelChanged",this);
      if(this.initialized)
      {
         this.modelChanged({target:this._eaInventoryMounts});
      }
   }
   function get inventoryMounts()
   {
      return this._eaInventoryMounts;
   }
   function get currentOverItem()
   {
      return this._oOverMount;
   }
   function set currentTab(sTab)
   {
      this._sCurrentTab = sTab;
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.ui.MountStorage.CLASS_NAME);
   }
   function callClose()
   {
      this.api.network.Exchange.leave();
      return true;
   }
   function createChildren()
   {
      this.hideViewersAndButtons();
      this.addToQueue({object:this,method:this.addListeners});
      this.addToQueue({object:this,method:this.initTexts});
      this.addToQueue({object:this,method:this.initData});
      this.addToQueue({object:this,method:this.initMountViewerTab});
      this.api.ui.unloadLastUIAutoHideComponent();
   }
   function addListeners()
   {
      this.api.datacenter.Player.addEventListener("mountChanged",this);
      this.api.datacenter.Player.mount.addEventListener("nameChanged",this);
      this._cbFilterShed.addEventListener("itemSelected",this);
      this._cbFilterPark.addEventListener("itemSelected",this);
      this._cbFilterInventory.addEventListener("itemSelected",this);
      this._dgInventory.addEventListener("itemSelected",this);
      this._dgInventory.addEventListener("itemRollOver",this);
      this._dgInventory.addEventListener("itemRollOut",this);
      this._dgMountPark.addEventListener("itemSelected",this);
      this._dgMountPark.addEventListener("itemRollOver",this);
      this._dgMountPark.addEventListener("itemRollOut",this);
      this._dgShed.addEventListener("itemSelected",this);
      this._dgShed.addEventListener("itemRollOver",this);
      this._dgShed.addEventListener("itemRollOut",this);
      this._btnClose.addEventListener("click",this);
      this._btnShed.addEventListener("click",this);
      this._btnGiveBack.addEventListener("click",this);
      this._btnMountPark.addEventListener("click",this);
      this._btnInventory.addEventListener("click",this);
      this._btnEquip.addEventListener("click",this);
      this._btnAction.addEventListener("click",this);
      this._btnAction.addEventListener("over",this);
      this._btnAction.addEventListener("out",this);
      this._btnInventoryInfos.addEventListener("over",this);
      this._btnInventoryInfos.addEventListener("out",this);
      this._btnSearchShed.addEventListener("click",this);
      this._btnSearchPark.addEventListener("click",this);
      this._btnSearchInventory.addEventListener("click",this);
      this._tiSearchShed.addEventListener("change",this);
      this._tiSearchPark.addEventListener("change",this);
      this._tiSearchInventory.addEventListener("change",this);
      this.api.kernel.KeyManager.addShortcutsListener("onShortcut",this);
      this._lblInventoryNoMount.onRelease = function()
      {
         this._parent.click({target:this._parent._btnInventoryMount});
      };
      this._lblInventoryNoMount.onRollOver = function()
      {
         this._parent.overEquipMount();
      };
      this._lblInventoryNoMount.onRollOut = function()
      {
         this._parent.outEquipMount();
      };
   }
   function overEquipMount()
   {
      this._oOverMount = this.api.datacenter.Player.mount;
      this._nOverFrom = dofus.graphics.gapi.ui.MountStorage.EQUIP;
   }
   function outEquipMount()
   {
      this._oOverMount = undefined;
   }
   function initTexts()
   {
      this._winEquip.title = this.api.lang.getText("MOUNT_INVENTORY");
      this._btnShed.label = this.api.lang.getText("MOUNT_SHED_ACTION") + " (" + this.api.kernel.KeyManager.getCurrentShortcut("PADDOCK_TRANSFER_TO_SHED").d + ")";
      this._btnMountPark.label = this.api.lang.getText("MOUNT_PARK_ACTION") + " (" + this.api.kernel.KeyManager.getCurrentShortcut("PADDOCK_TRANSFER_TO_PADDOCK").d + ")";
      this._btnInventory.label = this.api.lang.getText("MOUNT_CERTIFICATE_ACTION") + " (" + this.api.kernel.KeyManager.getCurrentShortcut("PADDOCK_TRANSFER_TO_INVENTORY").d + ")";
      this._btnEquip.label = this.api.lang.getText("MOUNT_INVENTORY_ACTION") + " (" + this.api.kernel.KeyManager.getCurrentShortcut("PADDOCK_EQUIP_MOUNT").d + ")";
      this._lblTitle.text = this.api.lang.getText("MOUNT_MANAGER");
      this._lblEquipNoMount.text = this.api.lang.getText("MOUNT_NO_EQUIP");
      this._dgShed.columnsNames = this._dgMountPark.columnsNames = this._dgInventory.columnsNames = ["T.","S.",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("LEVEL_SMALL"),""];
      this.fillTypeCombobox(this._cbFilterShed);
      this.fillTypeCombobox(this._cbFilterPark);
      this.fillTypeCombobox(this._cbFilterInventory);
      this.initSearchInput(this._tiSearchShed);
      this.initSearchInput(this._tiSearchPark);
      this.initSearchInput(this._tiSearchInventory);
      this.enableSearchShed(false);
      this.enableSearchPark(false);
      this.enableSearchInventory(false);
   }
   function initData()
   {
      this.modelChanged({target:this._eaMount});
      this.modelChanged({target:this._eaParkMounts});
      this.modelChanged({target:this._eaInventoryMounts});
      this.refreshTitles();
      this.mountChanged();
   }
   function initMountViewerTab()
   {
      this._mvMountViewer.currentTab = this._sCurrentTab;
   }
   function initSearchInput(ti)
   {
      ti.placeholder = ank.utils.PatternDecoder.combine(this.api.lang.getText("SEARCH_MINIMUM_CHARACTERS",[dofus.Constants.INV_SEARCH_MIN_CHARACTERS]),null,dofus.Constants.INV_SEARCH_MIN_CHARACTERS < 2);
      ti.restrict = dofus.Constants.INV_SEARCH_RESTRICT;
   }
   function enableSearchShed(bEnable)
   {
      this._tiSearchShed._visible = bEnable;
      this._cbFilterShed._visible = !bEnable;
      if(bEnable)
      {
         this._cbFilterShed.closeList();
         this._tiSearchShed.setFocus();
      }
      else
      {
         this._tiSearchShed.clearText();
         if(this._sSearchShed.length > 0)
         {
            this._sSearchShed = "";
            this._dgShed.dataProviderKeepSort = this.makeDataProvider(this._eaMount,this._cbFilterShed,this._sSearchShed);
         }
      }
   }
   function enableSearchPark(bEnable)
   {
      this._tiSearchPark._visible = bEnable;
      this._cbFilterPark._visible = !bEnable;
      if(bEnable)
      {
         this._cbFilterPark.closeList();
         this._tiSearchPark.setFocus();
      }
      else
      {
         this._tiSearchPark.clearText();
         if(this._sSearchPark.length > 0)
         {
            this._sSearchPark = "";
            this._dgMountPark.dataProviderKeepSort = this.makeDataProvider(this._eaParkMounts,this._cbFilterPark,this._sSearchPark);
         }
      }
   }
   function enableSearchInventory(bEnable)
   {
      this._tiSearchInventory._visible = bEnable;
      this._cbFilterInventory._visible = !bEnable;
      if(bEnable)
      {
         this._cbFilterInventory.closeList();
         this._tiSearchInventory.setFocus();
      }
      else
      {
         this._tiSearchInventory.clearText();
         if(this._sSearchInventory.length > 0)
         {
            this._sSearchInventory = "";
            this._dgInventory.dataProviderKeepSort = this.makeDataProvider(this._eaInventoryMounts,this._cbFilterInventory,this._sSearchInventory);
         }
      }
   }
   function hideGiveBackButton(bHide)
   {
      this._mcArrowGiveBack._visible = !bHide;
      this._btnGiveBack._visible = !bHide;
   }
   function hideShedButton(bHide)
   {
      this._mcArrowInventory._visible = !bHide;
      this._btnShed._visible = !bHide;
   }
   function hideMountParkButton(bHide)
   {
      this._mcRectanglePreview._visible = !bHide;
      this._btnMountPark._visible = !bHide;
   }
   function hideCertificateButton(bHide)
   {
      this._mcArrowShed._visible = !bHide;
      this._btnInventory._visible = !bHide;
   }
   function hideInventoryButton(bHide)
   {
      this._mcArrowEquip._visible = !bHide;
      this._btnEquip._visible = !bHide;
   }
   function hideMountViewer(bHide)
   {
      this._winMountViewer._visible = !bHide;
      this._mvMountViewer._visible = !bHide;
      this._btnAction._visible = !bHide;
   }
   function hideAllButtons(bHide)
   {
      this.hideShedButton(bHide);
      this.hideMountParkButton(bHide);
      this.hideCertificateButton(bHide);
      this.hideInventoryButton(bHide);
      this.hideGiveBackButton(true);
   }
   function hideViewersAndButtons()
   {
      this.hideAllButtons(true);
      this.hideMountViewer(true);
   }
   function fillTypeCombobox(cb)
   {
      var _loc3_ = cb.selectedItem.id;
      var _loc4_ = new ank.utils.ExtendedArray();
      _loc4_.push({label:this.api.lang.getText("WITHOUT_TYPE_FILTER"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_ALL});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_FECONDABLE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_FECONDABLE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NOT_FECONDABLE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NOT_FECONDABLE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_SERENITY_POSITIVE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_SERENITY_POSITIVE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_SERENITY_NEGATIVE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_SERENITY_NEGATIVE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_SERENITY_MEDIUM"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_SERENITY_MEDIUM});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NEED_LOVE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_LOVE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NEED_STAMINA"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_STAMINA});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NEED_ENERGY"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_ENERGY});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NEED_MATURITY"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_MATURITY});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_LOVE_OK"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_LOVE_OK});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_STAMINA_OK"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_STAMINA_OK});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_ENERGY_MAX"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_ENERGY_MAX});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_FECONDEE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_PREGNANT});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NONAME"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NO_NAME});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_MUSTXP"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_TO_TRAIN});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_NOTIRED"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_NOT_TIRED});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_TIRED"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_TIRED});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_STERILE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_STERILE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_MOUNTABLE"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_MOUNTABLE});
      _loc4_.push({label:this.api.lang.getText("MOUNT_FILTER_CAPACITY"),id:dofus.graphics.gapi.ui.MountStorage.FILTER_SPECIAL});
      cb.dataProvider = _loc4_;
      var _loc5_ = -1;
      var _loc6_ = 0;
      while(_loc6_ < _loc4_.length)
      {
         if(_loc4_[_loc6_].id == _loc3_)
         {
            _loc5_ = _loc6_;
            break;
         }
         _loc6_ = _loc6_ + 1;
      }
      cb.selectedIndex = _loc5_ == -1 ? 0 : _loc5_;
   }
   function makeDataProvider(eaSrc, cbFilter, sSearch)
   {
      var _loc5_ = cbFilter.selectedItem.id;
      var _loc6_ = sSearch.length > 0;
      var _loc7_ = this.api.lang.getText("NO_NAME");
      var _loc8_ = _loc5_ == dofus.graphics.gapi.ui.MountStorage.FILTER_ALL;
      if(_loc8_ && !_loc6_)
      {
         return eaSrc.clone();
      }
      var _loc9_ = new ank.utils.ExtendedArray();
      var _loc10_ = eaSrc.length;
      var _loc11_ = 0;
      var _loc12_;
      while(_loc11_ < _loc10_)
      {
         _loc12_ = eaSrc[_loc11_];
         if(!(!_loc8_ && !this.matchesFilter(_loc12_,_loc5_,_loc7_)))
         {
            if(!(_loc6_ && !this.matchesSearch(_loc12_,sSearch)))
            {
               _loc9_.push(_loc12_);
            }
         }
         _loc11_ = _loc11_ + 1;
      }
      return _loc9_;
   }
   function matchesSearch(oMount, sSearch)
   {
      var _loc4_ = new ank.utils.ExtendedString(oMount.name).removeAccents().toUpperCase();
      if(_loc4_.indexOf(sSearch) != -1)
      {
         return true;
      }
      var _loc5_ = new ank.utils.ExtendedString(oMount.modelName).removeAccents().toUpperCase();
      return _loc5_.indexOf(sSearch) != -1;
   }
   function matchesFilter(oMount, nFilter, sNoName)
   {
      var _loc5_;
      switch(nFilter)
      {
         case dofus.graphics.gapi.ui.MountStorage.FILTER_FECONDABLE:
            _loc5_ = !oMount.wild ? oMount.level >= 5 : oMount.level >= 1;
            return oMount.mature && (oMount.love >= dofus.datacenter.Mount.STAT_READY_THRESHOLD && (oMount.stamina >= dofus.datacenter.Mount.STAT_READY_THRESHOLD && _loc5_));
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NOT_FECONDABLE:
            return oMount.level >= 5 && (oMount.reprod != oMount.reprodMax && (oMount.reprod != -1 && !oMount.fecondable));
         case dofus.graphics.gapi.ui.MountStorage.FILTER_SERENITY_POSITIVE:
            return oMount.serenity >= 0;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_SERENITY_NEGATIVE:
            return oMount.serenity < 0;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_SERENITY_MEDIUM:
            return oMount.serenity >= - dofus.datacenter.Mount.SERENITY_NEUTRAL_RANGE && oMount.serenity <= dofus.datacenter.Mount.SERENITY_NEUTRAL_RANGE;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_LOVE:
            return oMount.love < dofus.datacenter.Mount.STAT_READY_THRESHOLD;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_STAMINA:
            return oMount.stamina < dofus.datacenter.Mount.STAT_READY_THRESHOLD;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_ENERGY:
            return oMount.energy < oMount.energyMax;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NEED_MATURITY:
            return oMount.maturity < oMount.maturityMax;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_LOVE_OK:
            return oMount.love >= dofus.datacenter.Mount.STAT_READY_THRESHOLD;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_STAMINA_OK:
            return oMount.stamina >= dofus.datacenter.Mount.STAT_READY_THRESHOLD;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_ENERGY_MAX:
            return oMount.energy == oMount.energyMax;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_PREGNANT:
            return oMount.fecondation > 0;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NO_NAME:
            return oMount.name == sNoName;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_TO_TRAIN:
            return oMount.mature && oMount.level < 5;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_NOT_TIRED:
            return oMount.tired < oMount.tiredMax;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_TIRED:
            return oMount.tired == oMount.tiredMax;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_STERILE:
            return oMount.reprod == oMount.reprodMax;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_MOUNTABLE:
            return oMount.mountable;
         case dofus.graphics.gapi.ui.MountStorage.FILTER_SPECIAL:
            return oMount.capacities.length > 0;
         default:
            return false;
      }
   }
   function updateWindowTitle(win, sText_, nQty, nQtyMax)
   {
      win.title = sText_ + " (" + nQty + "/" + nQtyMax + ")";
   }
   function mountChanged(oEvent)
   {
      this.hideViewersAndButtons();
      var _loc3_ = this.api.datacenter.Player.mount;
      var _loc4_ = _loc3_ != undefined;
      if(_loc4_)
      {
         this._lblEquipMountModel.text = _loc3_.modelName;
         this._lblEquipMountName.text = _loc3_.name;
         this._lblEquipMountLevel.text = this.api.lang.getText("LEVEL") + " : " + _loc3_.level;
         this._ldrSprite.colors = [_loc3_.color1,_loc3_.color2,_loc3_.color3];
         this._ldrSprite.contentPath = _loc3_.gfxID;
      }
      this._lblEquipNoMount._visible = !_loc4_;
      this._lblEquipMountModel._visible = _loc4_;
      this._lblEquipMountName._visible = _loc4_;
      this._lblEquipMountLevel._visible = _loc4_;
      this._ldrSprite._visible = _loc4_;
      this._lblInventoryNoMount._visible = _loc4_;
   }
   function modelChanged(oEvent)
   {
      this.hideViewersAndButtons();
      switch(oEvent.target)
      {
         case this._eaMount:
            this._dgShed.dataProviderKeepSort = this.makeDataProvider(this._eaMount,this._cbFilterShed,this._sSearchShed);
            break;
         case this._eaParkMounts:
            this._dgMountPark.dataProviderKeepSort = this.makeDataProvider(this._eaParkMounts,this._cbFilterPark,this._sSearchPark);
            break;
         case this._eaInventoryMounts:
            this._dgInventory.dataProviderKeepSort = this.makeDataProvider(this._eaInventoryMounts,this._cbFilterInventory,this._sSearchInventory);
         default:
            return;
      }
   }
   function setStorageCounts(nShedCount, nShedMax, nParkCount, nParkMax, nCertInventory, nCertBank, nCertBigStore, nCertMax)
   {
      this._nShedCount = nShedCount;
      this._nShedMax = nShedMax;
      this._nParkCount = nParkCount;
      this._nParkMax = nParkMax;
      this._nCertificateInventory = nCertInventory;
      this._nCertificateBank = nCertBank;
      this._nCertificateBigStore = nCertBigStore;
      this._nCertificateMax = nCertMax;
      if(this._mcArrowCertificate.initialized)
      {
         this.refreshTitles();
      }
   }
   function refreshTitles()
   {
      this.updateWindowTitle(this._mcArrowCertificate,this.api.lang.getText("MOUNT_SHED"),this._nShedCount,this._nShedMax);
      this.updateWindowTitle(this._winShed,this.api.lang.getText("MOUNT_PARK"),this._nParkCount,this._nParkMax);
      var _loc2_ = this._nCertificateInventory + this._nCertificateBank + this._nCertificateBigStore;
      this.updateWindowTitle(this._winInventory,this.api.lang.getText("INVENTORY_SHORTCUT"),_loc2_,this._nCertificateMax);
   }
   function moveMountTo(oMount, nFrom, nTarget)
   {
      if(nFrom == nTarget)
      {
         return undefined;
      }
      this.api.network.Exchange.moveMount(nFrom,nTarget,oMount.ID);
   }
   function castrateMount(oMount, nFrom)
   {
      this._oActionMount = oMount;
      this._nActionFrom = nFrom;
      this.api.kernel.showMessage(undefined,this.api.lang.getText("DO_U_CASTRATE_YOUR_MOUNT"),"CAUTION_YESNO",{name:"CastrateMount",listener:this});
   }
   function giveBackMount(oMount, nFrom)
   {
      if(oMount == undefined || (nFrom != dofus.graphics.gapi.ui.MountStorage.MOUNTPARK || oMount.isMine))
      {
         return undefined;
      }
      if(!this.api.datacenter.Player.guildInfos.playerRights.canGiveBackMemberMount)
      {
         return undefined;
      }
      this._oActionMount = oMount;
      this._nActionFrom = nFrom;
      this.api.kernel.showMessage(undefined,this.api.lang.getText("DO_U_GIVE_BACK_THIS_MOUNT",[oMount.name,oMount.ownerName]),"CAUTION_YESNO",{name:"GiveBackMount",listener:this});
   }
   function freeMount(oMount, nFrom)
   {
      this._oActionMount = oMount;
      this._nActionFrom = nFrom;
      this.api.kernel.showMessage(undefined,this.api.lang.getText("DO_U_KILL_YOUR_MOUNT"),"CAUTION_YESNO",{name:"FreeMount",listener:this});
   }
   function renameMount(oMount, nFrom)
   {
      var _loc4_ = dofus.graphics.gapi.ui.PopupText(this.api.ui.loadUIComponent("PopupText","PopupText",{value:oMount.name,restrict:"a-zA-Z",maxChars:16,params:{mount:oMount,from:nFrom}}));
      _loc4_.addEventListener("validate",this);
   }
   function feedMount(oMount, nFrom)
   {
      this.api.ui.loadUIComponent("ChooseFeed","ChooseFeed",{itemsType:["isFoodForMount"],item:oMount,storageInterface:nFrom,storageRideID:oMount.ID});
   }
   function validate(oEvent_)
   {
      var _loc3_ = oEvent_.value;
      if(_loc3_ == "")
      {
         return undefined;
      }
      var _loc4_ = oEvent_.params.mount;
      var _loc5_ = oEvent_.params.from;
      this.api.network.Exchange.renameMount(_loc5_,_loc4_.ID,_loc3_);
   }
   function yes(oEvent_)
   {
      switch(oEvent_.target._name)
      {
         case "AskYesNoCastrateMount":
            this.api.network.Exchange.castrateMount(this._nActionFrom,this._oActionMount.ID);
            break;
         case "AskYesNoGiveBackMount":
            this.moveMountTo(this._oActionMount,this._nActionFrom,dofus.graphics.gapi.ui.MountStorage.SHED);
            break;
         case "AskYesNoFreeMount":
            this.api.network.Exchange.freeMount(this._nActionFrom,this._oActionMount.ID);
         default:
            return;
      }
   }
   function createMountPopupMenu(oMount, nFrom)
   {
      if(nFrom == undefined)
      {
         nFrom = this._nOverFrom;
      }
      var _loc4_ = !(nFrom == dofus.graphics.gapi.ui.MountStorage.MOUNTPARK && !oMount.isMine);
      var _loc5_ = !_loc4_ && this.api.datacenter.Player.guildInfos.playerRights.canGiveBackMemberMount;
      var _loc6_ = this.api.ui.createPopupMenu();
      _loc6_.addStaticItem(this.api.lang.getText("MOUNT_MOVE_TO",[oMount.name]));
      _loc6_.addItem(this.api.lang.getText("MOUNT_SHED"),this,this.moveMountTo,[oMount,nFrom,dofus.graphics.gapi.ui.MountStorage.SHED],_loc4_ && nFrom != dofus.graphics.gapi.ui.MountStorage.SHED);
      _loc6_.addItem(this.api.lang.getText("MOUNT_PARK"),this,this.moveMountTo,[oMount,nFrom,dofus.graphics.gapi.ui.MountStorage.MOUNTPARK],_loc4_ && nFrom != dofus.graphics.gapi.ui.MountStorage.MOUNTPARK);
      _loc6_.addItem(this.api.lang.getText("INVENTORY_SHORTCUT"),this,this.moveMountTo,[oMount,nFrom,dofus.graphics.gapi.ui.MountStorage.INVENTORY],_loc4_ && nFrom != dofus.graphics.gapi.ui.MountStorage.INVENTORY);
      _loc6_.addItem(this.api.lang.getText("MOUNT_INVENTORY"),this,this.moveMountTo,[oMount,nFrom,dofus.graphics.gapi.ui.MountStorage.EQUIP],_loc4_ && nFrom != dofus.graphics.gapi.ui.MountStorage.EQUIP);
      _loc6_.addItem(this.api.lang.getText("MOUNT_GIVE_BACK_ACTION") + " " + oMount.ownerName,this,this.giveBackMount,[oMount,nFrom],_loc5_);
      _loc6_.addStaticItem(this.api.lang.getText("MOUNT_ACTION_TOOLTIP"));
      _loc6_.addItem(this.api.lang.getText("MOUNT_FEED_TOOLTIP"),this,this.feedMount,[oMount,nFrom],_loc4_ && oMount.energy < oMount.energyMax);
      _loc6_.addItem(this.api.lang.getText("MOUNT_RENAME_TOOLTIP"),this,this.renameMount,[oMount,nFrom],_loc4_);
      _loc6_.addItem(this.api.lang.getText("MOUNT_CASTRATE_TOOLTIP"),this,this.castrateMount,[oMount,nFrom],_loc4_ && oMount.reprod != -1);
      _loc6_.addItem(this.api.lang.getText("MOUNT_KILL_TOOLTIP"),this,this.freeMount,[oMount,nFrom],_loc4_);
      _loc6_.show(_root._xmouse,_root._ymouse);
   }
   function click(oEvent)
   {
      switch(oEvent.target)
      {
         case this._btnClose:
            this.callClose();
            break;
         case this._btnEquipMount:
            this._nSelectFrom = dofus.graphics.gapi.ui.MountStorage.EQUIP;
            this._mvMountViewer.mount = this.api.datacenter.Player.mount;
            this.hideAllButtons(false);
            this.hideMountViewer(false);
            this.hideInventoryButton(true);
            break;
         case this._btnShed:
            this.moveMountTo(this._mvMountViewer.mount,this._nSelectFrom,dofus.graphics.gapi.ui.MountStorage.SHED);
            break;
         case this._btnGiveBack:
            this.giveBackMount(this._mvMountViewer.mount,this._nSelectFrom);
            break;
         case this._btnEquip:
            this.moveMountTo(this._mvMountViewer.mount,this._nSelectFrom,dofus.graphics.gapi.ui.MountStorage.EQUIP);
            break;
         case this._btnMountPark:
            this.moveMountTo(this._mvMountViewer.mount,this._nSelectFrom,dofus.graphics.gapi.ui.MountStorage.MOUNTPARK);
            break;
         case this._btnInventory:
            this.moveMountTo(this._mvMountViewer.mount,this._nSelectFrom,dofus.graphics.gapi.ui.MountStorage.INVENTORY);
            break;
         case this._btnAction:
            this.createMountPopupMenu(this._mvMountViewer.mount,this._nSelectFrom);
         default:
            return;
         case this._btnSearchShed:
            this.enableSearchShed(this._btnSearchShed.selected);
            return undefined;
         case this._btnSearchPark:
            this.enableSearchPark(this._btnSearchPark.selected);
            return undefined;
         case this._btnSearchInventory:
            this.enableSearchInventory(this._btnSearchInventory.selected);
            return undefined;
      }
   }
   function itemSelected(oEvent)
   {
      this.hideAllButtons(false);
      switch(oEvent.target)
      {
         case this._dgShed:
            this._nSelectFrom = dofus.graphics.gapi.ui.MountStorage.SHED;
            this._mvMountViewer.mount = oEvent.row.item;
            this.hideShedButton(true);
            this.hideMountViewer(false);
            return;
         case this._dgMountPark:
            this._nSelectFrom = dofus.graphics.gapi.ui.MountStorage.MOUNTPARK;
            this._mvMountViewer.mount = oEvent.row.item;
            this.hideMountParkButton(true);
            if(this._mvMountViewer.mount != undefined && !this._mvMountViewer.mount.isMine)
            {
               this.hideShedButton(true);
               this.hideInventoryButton(true);
               this.hideCertificateButton(true);
               if(this.api.datacenter.Player.guildInfos.playerRights.canGiveBackMemberMount)
               {
                  this._btnGiveBack.label = this.api.lang.getText("MOUNT_GIVE_BACK_ACTION") + " " + this._mvMountViewer.mount.ownerName + " (" + this.api.kernel.KeyManager.getCurrentShortcut("PADDOCK_MOUNT_GIVEBACK").d + ")";
                  this.hideGiveBackButton(false);
               }
            }
            this.hideMountViewer(false);
            return;
         case this._dgInventory:
            this._nSelectFrom = dofus.graphics.gapi.ui.MountStorage.INVENTORY;
            this._mvMountViewer.mount = oEvent.row.item;
            this.hideCertificateButton(true);
            this.hideMountViewer(false);
            return;
         case this._cbFilterShed:
            this._dgShed.dataProvider = this.makeDataProvider(this._eaMount,this._cbFilterShed,this._sSearchShed);
            this.hideViewersAndButtons();
            return;
         case this._cbFilterPark:
            this._dgMountPark.dataProvider = this.makeDataProvider(this._eaParkMounts,this._cbFilterPark,this._sSearchPark);
            this.hideViewersAndButtons();
            return;
         case this._cbFilterInventory:
            this._dgInventory.dataProvider = this.makeDataProvider(this._eaInventoryMounts,this._cbFilterInventory,this._sSearchInventory);
            this.hideViewersAndButtons();
            return;
         default:
            this.hideViewersAndButtons();
            return;
      }
   }
   function itemRollOver(oEvent)
   {
      switch(oEvent.target)
      {
         case this._dgShed:
            this._oOverMount = oEvent.row.item;
            this._nOverFrom = dofus.graphics.gapi.ui.MountStorage.SHED;
            break;
         case this._dgMountPark:
            this._oOverMount = oEvent.row.item;
            this._nOverFrom = dofus.graphics.gapi.ui.MountStorage.MOUNTPARK;
            break;
         case this._dgInventory:
            this._oOverMount = oEvent.row.item;
            this._nOverFrom = dofus.graphics.gapi.ui.MountStorage.INVENTORY;
         default:
            return;
      }
   }
   function itemRollOut(oEvent)
   {
      this._oOverMount = undefined;
      this.api.ui.hideTooltip();
   }
   function over(oEvent_)
   {
      var _loc3_;
      switch(oEvent_.target)
      {
         case this._btnInventoryInfos:
            _loc3_ = this.api.lang.getText("INVENTORY_SHORTCUT") + " : " + this._nCertificateInventory;
            _loc3_ += "\n" + this.api.lang.getText("BANK") + " : " + this._nCertificateBank;
            _loc3_ += "\n" + this.api.lang.getText("BIGSTORE") + " : " + this._nCertificateBigStore;
            this.api.ui.showTooltip(_loc3_);
            break;
         case this._btnAction:
            this.api.ui.showTooltip(this.api.lang.getText("MOUNT_ACTION_TOOLTIP"));
         default:
            return;
      }
   }
   function out(oEvent)
   {
      this.api.ui.hideTooltip();
   }
   function change(oEvent_)
   {
      var _loc3_;
      switch(oEvent_.target)
      {
         case this._tiSearchShed:
            _loc3_ = this.normalizeSearch(this._tiSearchShed.text);
            if(_loc3_ == this._sSearchShed)
            {
               return undefined;
            }
            this._sSearchShed = _loc3_;
            this._dgShed.dataProviderKeepSort = this.makeDataProvider(this._eaMount,this._cbFilterShed,this._sSearchShed);
            break;
         case this._tiSearchPark:
            _loc3_ = this.normalizeSearch(this._tiSearchPark.text);
            if(_loc3_ == this._sSearchPark)
            {
               return undefined;
            }
            this._sSearchPark = _loc3_;
            this._dgMountPark.dataProviderKeepSort = this.makeDataProvider(this._eaParkMounts,this._cbFilterPark,this._sSearchPark);
            break;
         case this._tiSearchInventory:
            _loc3_ = this.normalizeSearch(this._tiSearchInventory.text);
            if(_loc3_ == this._sSearchInventory)
            {
               return undefined;
            }
            this._sSearchInventory = _loc3_;
            this._dgInventory.dataProviderKeepSort = this.makeDataProvider(this._eaInventoryMounts,this._cbFilterInventory,this._sSearchInventory);
      }
      this.hideViewersAndButtons();
   }
   function normalizeSearch(sText_)
   {
      if(sText_.length < dofus.Constants.INV_SEARCH_MIN_CHARACTERS)
      {
         return "";
      }
      return new ank.utils.ExtendedString(sText_).removeAccents().toUpperCase();
   }
   function nameChanged(oEvent)
   {
      this._lblEquipMountName.text = oEvent.name;
   }
   function onShortcut(sShortcut)
   {
      switch(sShortcut)
      {
         case "PADDOCK_TRANSFER_TO_SHED":
            if(this._btnShed._visible)
            {
               this.click({target:this._btnShed});
               return false;
            }
            break;
         case "PADDOCK_MOUNT_GIVEBACK":
            if(this._btnGiveBack._visible)
            {
               this.click({target:this._btnGiveBack});
               return false;
            }
            break;
         case "PADDOCK_TRANSFER_TO_PADDOCK":
            if(this._btnMountPark._visible)
            {
               this.click({target:this._btnMountPark});
               return false;
            }
            break;
         case "PADDOCK_TRANSFER_TO_INVENTORY":
            if(this._btnInventory._visible)
            {
               this.click({target:this._btnInventory});
               return false;
            }
            break;
         case "PADDOCK_EQUIP_MOUNT":
            if(this._btnEquip._visible)
            {
               this.click({target:this._btnEquip});
               return false;
            }
      }
      return true;
   }
}
