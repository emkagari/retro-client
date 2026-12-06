class dofus.extend.DofusLoaderEx
{
   var _parent;
   function DofusLoaderEx(parent)
   {
      this._parent = parent;
   }
   function parseConfigNodes(xNode, eaLauncherConf, eaConnServer, eaPorts, eaLangUrl)
   {
      while(xNode != null)
      {
         switch(xNode.nodeName)
         {
            case "debug":
               this._parent.applyDebugConfig(xNode.attributes);
               break;
            case "delay":
               _global.CONFIG.delay = Number(xNode.attributes.value);
               break;
            case "rdelay":
               _global.CONFIG.rdelay = Number(xNode.attributes.value);
               break;
            case "rcount":
               _global.CONFIG.rcount = Number(xNode.attributes.value);
               break;
            case "hardcore":
               _global.CONFIG.onlyHardcore = xNode.attributes.value == "true";
               break;
            case "streaming":
               _global.CONFIG.isStreaming = true;
               if(xNode.attributes.method)
               {
                  _global.CONFIG.streamingMethod = xNode.attributes.method;
               }
               else
               {
                  _global.CONFIG.streamingMethod = "compact";
               }
               this._parent.attachStreamingMisc();
               break;
            case "expo":
               _global.CONFIG.isExpo = xNode.attributes.value == "true";
               break;
            case "languages":
               _global.CONFIG.xmlLanguages = xNode.attributes.value.split(",");
               _global.CONFIG.skipLanguageCheck = xNode.attributes.skipcheck == "true" || xNode.attributes.skipcheck == "1";
               break;
            case "launchers":
               this.parseLaunchersNode(xNode,eaLauncherConf);
               break;
            case "connservers":
               this.parseConnServersNode(xNode,eaConnServer);
               break;
            case "ports":
               this.parsePortsNode(xNode,eaPorts);
               break;
            case "clientdata":
               this.parseClientDataNode(xNode,eaLangUrl);
               break;
            case "cacheasbitmap":
               this.parseCacheAsBitmapNode(xNode);
               break;
            case "servers":
               this.parseServersNode(xNode);
               break;
            case "login":
               _global.CONFIG.autoLogin = {account:xNode.attributes.account,password:xNode.attributes.password};
               break;
            default:
               this._parent.logUnknownNode(xNode.nodeName);
         }
         xNode = xNode.nextSibling;
      }
   }
   function parseLaunchersNode(xNode, eaLauncherConf)
   {
      var _loc4_ = xNode.firstChild;
      var _loc5_;
      var _loc6_;
      while(_loc4_ != null)
      {
         if(_loc4_.nodeName != "launcher")
         {
            break;
         }
         _loc5_ = _loc4_.attributes.name;
         _loc6_ = Number(_loc4_.attributes.port);
         if(_loc5_ != undefined && _loc6_ != undefined)
         {
            eaLauncherConf.push({label:_loc5_,data:{name:_loc5_,zaapConnectPort:_loc6_}});
         }
         _loc4_ = _loc4_.nextSibling;
      }
   }
   function parseConnServersNode(xNode, eaConnServer)
   {
      var _loc4_ = xNode.firstChild;
      var _loc5_;
      var _loc6_;
      while(_loc4_ != null)
      {
         if(_loc4_.nodeName != "connserver")
         {
            break;
         }
         _loc5_ = _loc4_.attributes.name;
         _loc6_ = _loc4_.attributes.url;
         if(_loc5_ != undefined && _loc6_ != undefined)
         {
            eaConnServer.push({label:_loc5_,data:{name:_loc5_,url:_loc6_}});
         }
         _loc4_ = _loc4_.nextSibling;
      }
   }
   function parsePortsNode(xNode, eaPorts)
   {
      var _loc4_ = xNode.firstChild;
      var _loc5_;
      while(_loc4_ != null)
      {
         if(_loc4_.nodeName != "port")
         {
            break;
         }
         _loc5_ = _loc4_.attributes.value;
         if(_loc5_ != undefined)
         {
            eaPorts.push({label:_loc5_,data:_loc5_});
         }
         _loc4_ = _loc4_.nextSibling;
      }
   }
   function parseClientDataNode(xNode, eaLangUrl)
   {
      var _loc4_ = xNode.firstChild;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      var _loc10_;
      var _loc11_;
      var _loc0_;
      var _loc12_;
      var _loc13_;
      while(_loc4_ != null)
      {
         _loc5_ = _loc4_.attributes.name;
         if(_loc5_ != undefined)
         {
            _loc6_ = {};
            _loc6_.name = _loc5_;
            _loc7_ = [];
            _loc8_ = _loc4_.firstChild;
            while(_loc8_ != null)
            {
               switch(_loc8_.nodeName)
               {
                  case "databank":
                     _loc9_ = Number(_loc8_.attributes.id);
                     if(_global.isNaN(_loc9_))
                     {
                        break;
                     }
                     _loc10_ = this.resolveDataBank(_loc7_,_loc9_);
                     _loc11_ = _loc8_.firstChild;
                     while(_loc11_ != null)
                     {
                        if((_loc0_ = _loc11_.nodeName) === "dataserver")
                        {
                           this.pushDataServer(_loc10_,_loc9_,_loc11_.attributes);
                        }
                        _loc11_ = _loc11_.nextSibling;
                     }
                     this.flushDataBanksCount(_loc10_);
                     break;
                  case "dataserver":
                     _loc12_ = dofus.utils.DofusTranslator.STANDARD_DATA_BANK;
                     _loc13_ = this.resolveDataBank(_loc7_,_loc12_);
                     this.pushDataServer(_loc13_,_loc12_,_loc8_.attributes);
                     this.flushDataBanksCount(_loc13_);
                     break;
                  default:
                     this._parent.logUnknownNode(xNode.nodeName);
               }
               _loc8_ = _loc8_.nextSibling;
            }
            _loc6_.dataBanks = _loc7_;
            if(_loc7_[dofus.utils.DofusTranslator.STANDARD_DATA_BANK].length > 0)
            {
               eaLangUrl.push({label:_loc6_.name,data:_loc6_});
            }
            _loc4_ = _loc4_.nextSibling;
         }
      }
   }
   function resolveDataBank(aDataBanks, nDataBankId)
   {
      var _loc4_ = aDataBanks[nDataBankId];
      if(_loc4_ == undefined)
      {
         _loc4_ = [];
         aDataBanks[nDataBankId] = _loc4_;
      }
      return _loc4_;
   }
   function pushDataServer(aDataBank, nDataBankId, oAttributes)
   {
      var _loc5_ = oAttributes.url;
      var _loc6_ = oAttributes.type;
      var _loc7_ = Number(oAttributes.priority);
      if(_loc5_ != undefined && _loc5_ != "")
      {
         aDataBank.push({url:_loc5_,type:_loc6_,priority:_loc7_,dataBankId:nDataBankId});
         System.security.allowDomain(_loc5_);
      }
   }
   function flushDataBanksCount(aDataBank)
   {
      var _loc3_ = this._parent.getOptionsSharedObject();
      _loc3_.data.dataBanksCount = aDataBank.length;
      _loc3_.flush();
   }
   function parseCacheAsBitmapNode(xNode)
   {
      var _loc3_ = xNode.firstChild;
      var _loc4_;
      var _loc5_;
      while(_loc3_ != null)
      {
         _loc4_ = _loc3_.attributes.element;
         _loc5_ = _loc3_.attributes.value == "true";
         _global.CONFIG.cacheAsBitmap[_loc4_] = _loc5_;
         _loc3_ = _loc3_.nextSibling;
      }
   }
   function parseServersNode(xNode)
   {
      var _loc3_ = xNode.firstChild;
      _global.CONFIG.customServersIP = [];
      var _loc4_;
      var _loc5_;
      var _loc6_;
      while(_loc3_ != null)
      {
         _loc4_ = _loc3_.attributes.id;
         _loc5_ = _loc3_.attributes.ip;
         _loc6_ = _loc3_.attributes.port;
         _global.CONFIG.customServersIP[_loc4_] = {ip:_loc5_,port:_loc6_};
         _loc3_ = _loc3_.nextSibling;
      }
   }
}
