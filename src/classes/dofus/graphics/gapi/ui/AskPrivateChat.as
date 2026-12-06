class dofus.graphics.gapi.ui.AskPrivateChat extends ank.gapi.ui.FlyWindow
{
   var _winBackground;
   var addToQueue;
   var api;
   var dispatchEvent;
   var gapi;
   var getStyle;
   var params;
   var unloadThis;
   static var CLASS_NAME = "AskPrivateChat";
   function AskPrivateChat()
   {
      super();
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.ui.AskPrivateChat.CLASS_NAME);
      this.gapi.getUIComponent("Banner").chatAutoFocus = false;
   }
   function destroy()
   {
      this.gapi.getUIComponent("Banner").chatAutoFocus = true;
   }
   function callClose()
   {
      this.unloadThis();
      return true;
   }
   function draw()
   {
      var _loc2_ = this.getStyle();
   }
   function initWindowContent()
   {
      var _loc2_ = this._winBackground.content;
      _loc2_._txtMessage.maxChars = dofus.Constants.MAX_MESSAGE_LENGTH;
      _loc2_._txtMessage.restrict = dofus.Constants.CHAT_ALLOWED_CHARACTERS;
      _loc2_._btnCancel.label = this.api.lang.getText("CANCEL_SMALL");
      _loc2_._btnAddFriend.label = this.api.lang.getText("ADD_TO_FRIENDS");
      _loc2_._btnSend.label = this.api.lang.getText("SEND");
      _loc2_._btnCancel.addEventListener("click",this);
      _loc2_._btnAddFriend.addEventListener("click",this);
      _loc2_._btnSend.addEventListener("click",this);
      this.api.kernel.KeyManager.addShortcutsListener("onShortcut",this);
      this.addToQueue({object:this,method:this.focusInput});
   }
   function focusInput()
   {
      Selection.setFocus(this._winBackground.content._txtMessage._tText);
   }
   function onShortcut(sShortcut)
   {
      if(sShortcut == "ACCEPT_CURRENT_DIALOG")
      {
         this.click({target:this._winBackground.content._btnSend});
         return false;
      }
      if(sShortcut == "NEXTTURN")
      {
         return false;
      }
      return true;
   }
   function click(oEvent)
   {
      var _loc3_;
      switch(oEvent.target._name)
      {
         case "_btnCancel":
            this.dispatchEvent({type:"cancel",params:this.params});
            this.unloadThis();
            break;
         case "_btnSend":
            _loc3_ = this._winBackground.content._txtMessage.text;
            _loc3_ = new ank.utils.ExtendedString(_loc3_).replace(String.fromCharCode(13)," ");
            this.dispatchEvent({type:"send",message:_loc3_,params:this.params});
            this.unloadThis();
            break;
         case "_btnAddFriend":
            this.dispatchEvent({type:"addfriend",params:this.params});
         default:
            return;
      }
   }
}
