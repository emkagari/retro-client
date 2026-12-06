class dofus.graphics.gapi.ui.banner.BannerButtons extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _aBannerLayout;
   var _aDefaultBannerLayout;
   var _bMoreButton;
   var _btnAchievement;
   var _btnEncyclopedia;
   var _btnEvenementialServer;
   var _btnFriends;
   var _btnGuild;
   var _btnInventory;
   var _btnJob;
   var _btnMap;
   var _btnMore;
   var _btnMount;
   var _btnPvP;
   var _btnQuests;
   var _btnSpells;
   var _btnStatsJob;
   var _btnTitle;
   var _mcMoreButtonBannerEnd;
   var _mcMoreButtonBg;
   var _parent;
   var addToQueue;
   var api;
   var attachMovie;
   var createEmptyMovieClip;
   var gapi;
   var getNextHighestDepth;
   var setMovieClipTransform;
   static var CLASS_NAME = "BannerButtons";
   static var DRAGGABLE_BUTTON_EVENTS = ["click","over","out","drag","drop"];
   static var BUTTON_MARGIN = 5;
   static var MORE_BUTTON_BOTTOM_MARGIN = 3;
   static var BUTTON_WIDTH = 24;
   static var BUTTON_HEIGHT = 24;
   static var BUTTONS_IN_BANNER = 8;
   static var BANNER_LAYOUT_VERSION = 4;
   static var BANNER_BUTTON_LIST = [{id:1,name:"_btnStatsJob",icon:"UI_BannerStatsIcon"},{id:2,name:"_btnSpells",icon:"UI_BannerSpellIcon"},{id:3,name:"_btnInventory",icon:"UI_BannerInventoryIcon"},{id:4,name:"_btnQuests",icon:"UI_BannerBookIcon"},{id:5,name:"_btnMap",icon:"UI_BannerMapIcon"},{id:6,name:"_btnFriends",icon:"UI_BannerFriendsIcon"},{id:7,name:"_btnGuild",icon:"UI_BannerGuildIcon"},{id:8,name:"_btnPvP",icon:"UI_BannerPvpIcon"},{id:9,name:"_btnMount",icon:"UI_BannerMountIcon"},{id:10,name:"_btnJob",icon:"UI_BannerJobIcon"},{id:11,name:"_btnAchievement",icon:"UI_BannerAchievementIcon"},{id:12,name:"_btnEvenementialServer",icon:"UI_BannerEventIcon"},{id:13,name:"_btnTitle",icon:"UI_BannerTitleIcon"},{id:14,name:"_btnEncyclopedia",icon:"UI_BannerEncyclopediaIcon"}];
   function BannerButtons()
   {
      super();
   }
   function get banner()
   {
      return dofus.graphics.gapi.ui.Banner(this._parent);
   }
   function get isMutant()
   {
      return this.banner.data.isMutant && !this.api.datacenter.Player.isAuthorized;
   }
   function get hasMount()
   {
      return this.banner.data.mount != undefined;
   }
   function get hasGuild()
   {
      return this.banner.data.guildInfos != undefined;
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.ui.banner.BannerButtons.CLASS_NAME);
   }
   function createChildren()
   {
      this.hideMoreButtons();
      this.addToQueue({object:this,method:this.initBannerLayout});
      this.addToQueue({object:this,method:this.initBannerButtons});
      this.addToQueue({object:this,method:this.addListeners});
      this.addToQueue({object:this,method:this.initData});
   }
   function addListeners()
   {
      var _loc2_ = [];
      for(var i in this._aBannerLayout)
      {
         _loc2_.push(this._aBannerLayout[i].name);
      }
      this.registerButtonEvents(_loc2_,dofus.graphics.gapi.ui.banner.BannerButtons.DRAGGABLE_BUTTON_EVENTS);
      this._btnMore.addEventListener("click",this);
      this._btnMore.addEventListener("over",this);
      this._btnMore.addEventListener("out",this);
      this.api.datacenter.Player.addEventListener("huntMatchmakingStatusChanged",this);
   }
   function initData()
   {
      this.updatePvPButtonState();
      this.createEmptyMovieClip("_mcMoreButtonBg",this._mcMoreButtonBannerEnd.getDepth() - 1);
      this._mcMoreButtonBg._y = this._mcMoreButtonBannerEnd._y;
      this._mcMoreButtonBg._x = this._mcMoreButtonBannerEnd._x;
      this._mcMoreButtonBannerEnd._visible = false;
   }
   function registerButtonEvents(aButtons, aEvents)
   {
      var _loc4_ = aButtons.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = this[aButtons[_loc5_]];
         _loc7_ = 0;
         while(_loc7_ < aEvents.length)
         {
            _loc6_.addEventListener(aEvents[_loc7_],this);
            _loc7_ = _loc7_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function updateBtnMoreIcon(sIcon)
   {
      this._btnMore.icon = sIcon;
   }
   function updateMoreButtonsWindow()
   {
      var _loc2_ = this._aBannerLayout;
      this._mcMoreButtonBannerEnd._visible = this._bMoreButton;
      for(var child in this._mcMoreButtonBg)
      {
         if(this._mcMoreButtonBg[child] instanceof MovieClip)
         {
            this._mcMoreButtonBg[child].removeMovieClip();
         }
      }
      var _loc3_ = dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      while(_loc3_ < _loc2_.length)
      {
         _loc4_ = ank.gapi.controls.Button(this[_loc2_[_loc3_].name]);
         _loc4_._visible = this._bMoreButton;
         _loc5_ = dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_HEIGHT + dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_MARGIN;
         _loc6_ = _loc5_ / 2 + dofus.graphics.gapi.ui.banner.BannerButtons.MORE_BUTTON_BOTTOM_MARGIN;
         if(this._bMoreButton)
         {
            _loc7_ = "_mcBgMoreButton" + _loc3_;
            _loc8_ = this._mcMoreButtonBg.attachMovie("MoreButtonBackground",_loc7_,this._mcMoreButtonBg.getNextHighestDepth());
            _loc8_._mcMask._height = _loc5_ + 0.1;
            _loc8_._y = (- _loc5_) * (_loc3_ - dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER) - _loc6_;
            this._mcMoreButtonBannerEnd._y = (- _loc5_) * (_loc3_ - dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER + 1) - this._mcMoreButtonBannerEnd._height - _loc6_;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function isButtonEnabled(sBtn)
   {
      var _loc0_;
      if((_loc0_ = sBtn) !== "_btnEvenementialServer")
      {
         return true;
      }
      return this.api.datacenter.ServerEvenemential.isActif;
   }
   function getIdLayout(aBtnLayout)
   {
      var _loc3_ = [];
      for(var i in aBtnLayout)
      {
         _loc3_.push(aBtnLayout[i].id);
      }
      return _loc3_;
   }
   function getLayoutFromIds(aIdLayout)
   {
      var _loc3_ = [];
      for(var i in aIdLayout)
      {
         for(var j in this._aDefaultBannerLayout)
         {
            if(this._aDefaultBannerLayout[j].id == Number(aIdLayout[i]))
            {
               _loc3_.push(this._aDefaultBannerLayout[j]);
               break;
            }
         }
      }
      return _loc3_;
   }
   function isLayoutComplete(aBtnLayout)
   {
      if(aBtnLayout.length != dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_BUTTON_LIST.length)
      {
         return false;
      }
      var _loc3_ = 0;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_BUTTON_LIST.length)
      {
         _loc4_ = false;
         _loc5_ = 0;
         while(_loc5_ < aBtnLayout.length)
         {
            if(aBtnLayout[_loc5_].id == dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_BUTTON_LIST[_loc3_].id)
            {
               _loc4_ = true;
               break;
            }
            _loc5_ = _loc5_ + 1;
         }
         if(!_loc4_)
         {
            return false;
         }
         _loc3_ = _loc3_ + 1;
      }
      return true;
   }
   function initBannerLayout()
   {
      this._aDefaultBannerLayout = [];
      for(var i in dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_BUTTON_LIST)
      {
         this._aDefaultBannerLayout.unshift(dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_BUTTON_LIST[i]);
      }
      var _loc2_ = this.api.kernel.OptionsManager.getOption("BannerLayout");
      var _loc3_ = this.api.kernel.OptionsManager.getOption("BannerLayoutVersion");
      var _loc4_ = this.getIdLayout(dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_BUTTON_LIST);
      var _loc5_;
      if(_loc2_.length > 0)
      {
         if(_loc3_ != dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_LAYOUT_VERSION)
         {
            _loc5_ = this.addNewButtonToBannerLayout(_loc4_,_loc2_);
            this._aBannerLayout = this.getLayoutFromIds(_loc5_);
            this.api.kernel.OptionsManager.setOption("BannerLayoutVersion",dofus.graphics.gapi.ui.banner.BannerButtons.BANNER_LAYOUT_VERSION);
            this.saveBannerLayout();
         }
         else
         {
            this._aBannerLayout = this.getLayoutFromIds(_loc2_);
            if(!this.isLayoutComplete(this._aBannerLayout))
            {
               this._aBannerLayout = this._aDefaultBannerLayout.concat();
               this.api.kernel.OptionsManager.resetBannerLayout();
            }
         }
      }
      else
      {
         this._aBannerLayout = this._aDefaultBannerLayout.concat();
      }
   }
   function initBannerButtons()
   {
      this.updateBannerButtons();
      this.lockBannerButtons(this.api.kernel.OptionsManager.getOption("BannerLayoutLocked"));
   }
   function swapBannerButton(btnToSwap, btnSwapped)
   {
      if(!btnToSwap || !btnSwapped)
      {
         return undefined;
      }
      if(btnToSwap == btnSwapped)
      {
         return undefined;
      }
      var _loc4_ = btnToSwap._name;
      var _loc5_ = btnSwapped._name;
      var _loc8_ = 0;
      var _loc9_;
      var _loc6_;
      var _loc7_;
      while(_loc8_ < this._aBannerLayout.length)
      {
         _loc9_ = this._aBannerLayout[_loc8_].name;
         if(_loc6_ == undefined && _loc9_ == _loc4_)
         {
            _loc6_ = _loc8_;
         }
         if(_loc7_ == undefined && _loc9_ == _loc5_)
         {
            _loc7_ = _loc8_;
         }
         _loc8_ = _loc8_ + 1;
      }
      if(_loc6_ == undefined || _loc7_ == undefined)
      {
         return undefined;
      }
      var _loc10_ = this._aBannerLayout[_loc6_];
      this._aBannerLayout[_loc6_] = this._aBannerLayout[_loc7_];
      this._aBannerLayout[_loc7_] = _loc10_;
      this.updateBannerButtons();
      this.saveBannerLayout();
   }
   function saveBannerLayout()
   {
      if(ank.utils.ExtendedArray.equals(this._aDefaultBannerLayout,this._aBannerLayout))
      {
         this.api.kernel.OptionsManager.resetBannerLayout();
         return undefined;
      }
      this.api.kernel.OptionsManager.setOption("BannerLayout",this.getIdLayout(this._aBannerLayout));
   }
   function addNewButtonToBannerLayout(aNewButtons, aOldButtons)
   {
      var _loc4_ = [];
      var _loc5_ = {};
      var _loc6_ = {};
      var _loc7_ = 0;
      while(_loc7_ < aNewButtons.length)
      {
         _loc5_[aNewButtons[_loc7_]] = true;
         _loc7_ = _loc7_ + 1;
      }
      var _loc8_ = 0;
      var _loc9_;
      while(_loc8_ < aOldButtons.length)
      {
         _loc9_ = aOldButtons[_loc8_];
         if(_loc5_[_loc9_] && !_loc6_[_loc9_])
         {
            _loc4_.push(_loc9_);
            _loc6_[_loc9_] = true;
         }
         _loc8_ = _loc8_ + 1;
      }
      var _loc10_ = 0;
      var _loc11_;
      while(_loc10_ < aNewButtons.length)
      {
         _loc11_ = aNewButtons[_loc10_];
         if(!_loc6_[_loc11_])
         {
            _loc4_.push(_loc11_);
            _loc6_[_loc11_] = true;
         }
         _loc10_ = _loc10_ + 1;
      }
      return _loc4_;
   }
   function updateBannerButtons()
   {
      var _loc2_ = this._aBannerLayout;
      var _loc3_ = _loc2_.length;
      var _loc4_ = dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_WIDTH + dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_MARGIN;
      var _loc5_ = - dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_HEIGHT / 2;
      var _loc6_ = - dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER * _loc4_ - dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_WIDTH / 2;
      var _loc7_ = dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_HEIGHT + dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_MARGIN;
      var _loc8_ = - dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_WIDTH / 2;
      var _loc9_ = - (this._mcMoreButtonBannerEnd._height + dofus.graphics.gapi.ui.banner.BannerButtons.MORE_BUTTON_BOTTOM_MARGIN + _loc7_ + this._mcMoreButtonBannerEnd._height / 3);
      var _loc10_ = 0;
      var _loc11_ = 0;
      var _loc12_;
      var _loc13_;
      var _loc14_;
      while(_loc11_ < _loc3_)
      {
         _loc12_ = _loc11_ >= dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER ? _loc11_ + 1 : _loc11_;
         _loc13_ = _loc2_[_loc11_].name;
         _loc14_ = this[_loc13_];
         if(_loc14_ == undefined)
         {
            _loc14_ = ank.gapi.controls.Button(this.attachMovie("DraggableButton",_loc13_,this.getNextHighestDepth(),{_width:dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_WIDTH,_height:dofus.graphics.gapi.ui.banner.BannerButtons.BUTTON_HEIGHT,backgroundDown:"ButtonBannerRoundDown",backgroundUp:"ButtonBannerRoundUp",styleName:"none",icon:_loc2_[_loc11_].icon}));
         }
         if(_loc12_ < dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER)
         {
            _loc14_._x = _loc6_ + _loc12_ * _loc4_;
            _loc14_._y = _loc5_;
            _loc14_._visible = true;
         }
         else
         {
            _loc14_._visible = this._bMoreButton;
            _loc14_._x = _loc8_;
            _loc14_._y = _loc9_ - _loc10_ * _loc7_;
            _loc10_ = _loc10_ + 1;
         }
         this.updateButtonState(_loc14_,this.isButtonEnabled(_loc13_));
         _loc11_ = _loc11_ + 1;
      }
   }
   function updateButtonState(btn, bEnabled_)
   {
      btn.enabled = bEnabled_;
      this.setMovieClipTransform(btn,!bEnabled_ ? {ra:70,rb:0,ga:70,gb:0,ba:70,bb:0} : {ra:100,rb:0,ga:100,gb:0,ba:100,bb:0});
   }
   function isButtonInMorePanel(sButtonName)
   {
      var _loc3_ = dofus.graphics.gapi.ui.banner.BannerButtons.BUTTONS_IN_BANNER;
      while(_loc3_ < this._aBannerLayout.length)
      {
         if(sButtonName == this._aBannerLayout[_loc3_].name)
         {
            return true;
         }
         _loc3_ = _loc3_ + 1;
      }
      return false;
   }
   function hideMoreButtons()
   {
      this._bMoreButton = false;
      this.updateMoreButtonsWindow();
      this.addToQueue({object:this,method:this.updateBtnMoreIcon,params:["UI_BannerMoreIcon"]});
   }
   function showMoreButtons()
   {
      this._bMoreButton = true;
      this.updateMoreButtonsWindow();
      this.addToQueue({object:this,method:this.updateBtnMoreIcon,params:["UI_BannerLessIcon"]});
   }
   function lockBannerButtons(bLocked)
   {
      var _loc3_ = this._aBannerLayout;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_.length)
      {
         ank.gapi.controls.DraggableButton(this[_loc3_[_loc4_].name]).dragAndDrop = !bLocked && !this.api.datacenter.Basics.inDemoMode;
         _loc4_ = _loc4_ + 1;
      }
   }
   function onMoreAskOpen()
   {
      this.api.sounds.events.onBannerRoundButtonClick();
      if(this._bMoreButton)
      {
         this.hideMoreButtons();
      }
      else
      {
         this.showMoreButtons();
      }
   }
   function onAskOpen(sComponentName, oComponentParams, oUIParams)
   {
      this.api.sounds.events.onBannerRoundButtonClick();
      this.banner.showSmileysEmotesPanel(false);
      this.hideMoreButtons();
      this.gapi.loadUIAutoHideComponent(sComponentName,sComponentName,oComponentParams,oUIParams);
   }
   function onStatsAskOpen()
   {
      this.api.sounds.events.onBannerRoundButtonClick();
      if(this.isMutant)
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
         return undefined;
      }
      this.banner.showSmileysEmotesPanel(false);
      this.hideMoreButtons();
      this.gapi.loadUIAutoHideComponent("StatsJob","StatsJob");
   }
   function onSpellAskOpen()
   {
      this.api.sounds.events.onBannerRoundButtonClick();
      if(this.isMutant)
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
         return undefined;
      }
      this.banner.showSmileysEmotesPanel(false);
      this.hideMoreButtons();
      this.gapi.loadUIAutoHideComponent("Spells","Spells");
   }
   function onGuildAskOpen(sCurrentTab)
   {
      this.api.sounds.events.onBannerRoundButtonClick();
      if(this.isMutant)
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
         return undefined;
      }
      var _loc3_;
      if(this.hasGuild)
      {
         _loc3_ = sCurrentTab == undefined ? "Members" : sCurrentTab;
         if(Key.isDown(Key.SHIFT))
         {
            if(!this.api.datacenter.Player.guildInfos.isValid)
            {
               this.api.kernel.showMessage(undefined,this.api.lang.getText("NOT_ENOUGHT_MEMBERS_IN_GUILD"),"ERROR_CHAT");
               return undefined;
            }
            _loc3_ = "TaxCollectors";
         }
         this.banner.showSmileysEmotesPanel(false);
         this.hideMoreButtons();
         this.gapi.loadUIAutoHideComponent("Guild","Guild",{currentTab:_loc3_});
      }
      else
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("UI_ONLY_FOR_GUILD"),"ERROR_CHAT");
      }
   }
   function updatePvPButtonState()
   {
      var _loc2_ = this.api.datacenter.Player.huntMatchmakingStatus;
      if(_loc2_ == undefined)
      {
         return undefined;
      }
      var _loc3_ = _loc2_.currentStatus;
      switch(_loc3_)
      {
         case "PLAYER_LEFT_MATCHMAKING":
         case "HUNT_STARTED":
         case "WAITING_FOR_START_CONFIRMATION_TIMEOUT":
            this._btnPvP.backgroundDown = "ButtonBannerRoundDown";
            this._btnPvP.backgroundUp = "ButtonBannerRoundUp";
            break;
         case "WAITING_FOR_TARGET":
            this._btnPvP.backgroundDown = "ButtonBannerRoundInSearchDown";
            this._btnPvP.backgroundUp = "ButtonBannerRoundInSearchUp";
            break;
         case "WAITING_FOR_START_CONFIRMATION":
            this._btnPvP.backgroundDown = "ButtonBannerRoundWaitResponseDown";
            this._btnPvP.backgroundUp = !dofus.Constants.TRIPLEFRAMERATE ? "ButtonBannerRoundWaitResponseUp" : "ButtonBannerRoundWaitResponseUp_TripleFramerate";
         default:
            return;
      }
   }
   function reloadBannerButtons()
   {
      this.initBannerLayout();
      this.initBannerButtons();
   }
   function click(oEvent_)
   {
      if(oEvent_.target == undefined)
      {
         return undefined;
      }
      this.api.kernel.GameManager.signalFightActivity();
      var _loc3_;
      switch(oEvent_.target)
      {
         case this._btnPvP:
            this.api.sounds.events.onBannerRoundButtonClick();
            if(this.api.datacenter.Player.alignment.index == 0)
            {
               this.api.kernel.showMessage(undefined,this.api.lang.getText("NEED_ALIGNMENT"),"ERROR_CHAT");
            }
            else
            {
               this.banner.showSmileysEmotesPanel(false);
               this.hideMoreButtons();
               this.gapi.loadUIAutoHideComponent("Conquest","Conquest",{currentTab:(!Key.isDown(Key.SHIFT) ? "Stats" : "Zones")});
            }
            break;
         case this._btnMount:
            this.api.sounds.events.onBannerRoundButtonClick();
            if(this.isMutant)
            {
               this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
               return undefined;
            }
            if(this.hasMount)
            {
               this.banner.showSmileysEmotesPanel(false);
               this.hideMoreButtons();
               if(Key.isDown(Key.SHIFT))
               {
                  this.api.network.Exchange.request(15);
               }
               else if(this.gapi.getUIComponent("MountAncestorsViewer") != undefined)
               {
                  this.gapi.unloadUIComponent("MountAncestorsViewer");
                  this.gapi.unloadUIComponent("Mount");
               }
               else
               {
                  this.gapi.loadUIAutoHideComponent("Mount","Mount");
               }
            }
            else
            {
               this.api.kernel.showMessage(undefined,this.api.lang.getText("UI_ONLY_FOR_MOUNT"),"ERROR_CHAT");
            }
            break;
         case this._btnGuild:
            this.onGuildAskOpen();
            break;
         case this._btnStatsJob:
            this.onStatsAskOpen();
            if(this.api.electron.enabled)
            {
               this.api.electron.eventClient("eventUIOpened",["stats_click"]);
            }
            break;
         case this._btnSpells:
            this.onSpellAskOpen();
            if(this.api.electron.enabled)
            {
               this.api.electron.eventClient("eventUIOpened",["spell_click"]);
            }
            break;
         case this._btnEvenementialServer:
            this.api.sounds.events.onBannerRoundButtonClick();
            if(!this.api.datacenter.ServerEvenemential.isActif)
            {
               this.api.kernel.showMessage(undefined,this.api.lang.getText("ERROR_226"),"ERROR_CHAT");
               return undefined;
            }
            this.banner.showSmileysEmotesPanel(false);
            this.hideMoreButtons();
            this.gapi.loadUIAutoHideComponent("ServerEvenemential","ServerEvenemential");
            break;
         case this._btnInventory:
            this.onAskOpen("Inventory");
            if(this.api.electron.enabled)
            {
               this.api.electron.eventClient("eventUIOpened",["inventory_click"]);
            }
            break;
         case this._btnQuests:
            this.onAskOpen("Quests");
            if(this.api.electron.enabled)
            {
               this.api.electron.eventClient("eventUIOpened",["quest_click"]);
            }
            break;
         case this._btnMap:
            this.onAskOpen("MapExplorer",undefined,{nHideSprites:1});
            if(this.api.electron.enabled)
            {
               this.api.electron.eventClient("eventUIOpened",["map_click"]);
            }
            break;
         case this._btnFriends:
            this.onAskOpen("Friends");
            if(this.api.electron.enabled)
            {
               this.api.electron.eventClient("eventUIOpened",["friend_click"]);
            }
            break;
         case this._btnAchievement:
            _loc3_ = this.api.lang.getDungeonFirstAchievementFromMap(this.api.datacenter.Map.subarea,this.api.datacenter.Map.id);
            if(_loc3_ != undefined)
            {
               this.onAskOpen("Achievements",{displayAchievementWithoutToggle:_loc3_});
            }
            else
            {
               this.onAskOpen("Achievements",{selectedCategory:dofus.graphics.gapi.ui.Achievements.SYNTHESIS_CATEGORY});
            }
            break;
         case this._btnJob:
            this.onAskOpen("JobViewer");
            break;
         case this._btnTitle:
            this.onAskOpen("TitleAndOrnament");
            break;
         case this._btnEncyclopedia:
            if(Key.isDown(Key.SHIFT))
            {
               this.onAskOpen("Encyclopedia",{_sCurrentTab:"Equipments"});
            }
            else
            {
               this.onAskOpen("Encyclopedia");
            }
            break;
         case this._btnMore:
            this.onMoreAskOpen();
         default:
            return;
      }
   }
   function over(oEvent_)
   {
      if(!this.gapi.isCursorHidden())
      {
         return undefined;
      }
      var _loc3_;
      var _loc4_;
      switch(oEvent_.target)
      {
         case this._btnPvP:
            _loc3_ = this.api.lang.getText("CONQUEST_WORD") + " " + this.api.lang.getText("AND") + " " + this.api.lang.getText("HUNT");
            _loc4_ = this.api.datacenter.Player.huntMatchmakingStatus;
            if(_loc4_ != undefined && _loc4_.currentStatus == "WAITING_FOR_START_CONFIRMATION")
            {
               _loc3_ += "\n\n" + this.api.lang.getText("HUNT_LOOKING_FOR_TARGET_HURRY_UP_ALIGN_" + this.api.datacenter.Player.alignment.index);
            }
            this.gapi.showTooltip(_loc3_);
            break;
         case this._btnMount:
            this.gapi.showTooltip(this.api.lang.getText("MY_MOUNT"));
            break;
         case this._btnEvenementialServer:
            if(this.api.datacenter.ServerEvenemential.isActif)
            {
               this.gapi.showTooltip(this.api.lang.getText("EVENEMENTIAL_SERVER"));
            }
            break;
         case this._btnGuild:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_GUILD"));
            break;
         case this._btnStatsJob:
            this.api.datacenter.Player.Level != 200 ? this.gapi.showTooltip(this.api.lang.getText("YOUR_STATS_JOB") + "\n\n" + this.api.lang.getText("NEXT_LEVEL") + " " + this.api.kernel.Console.getcurrentXPPercentText() + "\n" + this.api.lang.getText("REQUIRED") + " " + new ank.utils.ExtendedString(this.api.datacenter.Player.XPhigh - this.api.datacenter.Player.XP).addMiddleChar(" ",3) + " " + this.api.lang.getText("WORD_XP")) : this.gapi.showTooltip(this.api.lang.getText("YOUR_STATS_JOB"));
            break;
         case this._btnSpells:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_SPELLS"));
            break;
         case this._btnQuests:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_QUESTS"));
            break;
         case this._btnInventory:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_INVENTORY") + "\n\n" + this.api.datacenter.Player.getWeightText());
            break;
         case this._btnMap:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_BOOK"));
            break;
         case this._btnFriends:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_FRIENDS"));
            break;
         case this._btnAchievement:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_ACHIEVEMENTS"));
            break;
         case this._btnJob:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_JOBS"));
            break;
         case this._btnTitle:
            this.gapi.showTooltip(this.api.lang.getText("YOUR_TITLES"));
            break;
         case this._btnEncyclopedia:
            this.gapi.showTooltip(this.api.lang.getText("ENCYCLOPEDIA"));
         default:
            return;
      }
   }
   function out(oEvent_)
   {
      this.gapi.hideTooltip();
   }
   function drag(oEvent_)
   {
      if(oEvent_.target == undefined)
      {
         return undefined;
      }
      this.gapi.removeCursor();
      this.gapi.setCursor(oEvent_.data,{width:32,height:32},false);
   }
   function drop(oEvent_)
   {
      var _loc3_ = oEvent_.data.source;
      var _loc4_ = oEvent_.target;
      this.swapBannerButton(_loc3_,_loc4_);
   }
   function huntMatchmakingStatusChanged(oEvent_)
   {
      this.updatePvPButtonState();
   }
}
