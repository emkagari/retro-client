class dofus.managers.ColorsManager extends dofus.utils.ApiElement
{
   var initialize;
   static var _sSelf = null;
   function ColorsManager(oAPI)
   {
      super();
      dofus.managers.ColorsManager._sSelf = this;
      this.initialize(oAPI);
   }
   static function getInstance()
   {
      return dofus.managers.ColorsManager._sSelf;
   }
   function applyColorFromObject(mc_, zone_, oObject)
   {
      var _loc5_ = this.getColor(zone_,oObject);
      this.applyColor(mc_,_loc5_);
   }
   function applyColor(mc_, nColor)
   {
      if(nColor == -1 || nColor == undefined)
      {
         return undefined;
      }
      var _loc4_ = (nColor & 0xFF0000) >> 16;
      var _loc5_ = (nColor & 0xFF00) >> 8;
      var _loc6_ = nColor & 0xFF;
      var _loc7_ = new Color(mc_);
      var _loc8_ = {};
      _loc8_ = {ra:0,ga:0,ba:0,rb:_loc4_,gb:_loc5_,bb:_loc6_};
      _loc7_.setTransform(_loc8_);
   }
   function getColor(zone_, oObject)
   {
      var _loc4_ = oObject["color" + zone_];
      if(_loc4_ == -1 || _loc4_ == undefined)
      {
         _loc4_ = oObject["c" + zone_];
      }
      return _loc4_;
   }
}
