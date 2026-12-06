class dofus.datacenter.ParkMount extends dofus.datacenter.PlayableCharacter
{
   var _bOwnedByPlayerAccount;
   var _lang;
   var api;
   var initialize;
   var modelID;
   var _sOwnerName = "-1";
   function ParkMount(sID, clipClass, sGfxFile, cellNum, dir, gfxID, nModelID)
   {
      super();
      this.initialize(sID,clipClass,sGfxFile,cellNum,dir,gfxID);
      this.modelID = nModelID;
      this._lang = _global.API.lang.getMountText(nModelID);
   }
   function get color1()
   {
      return this._lang.c1;
   }
   function get color2()
   {
      return this._lang.c2;
   }
   function get color3()
   {
      return this._lang.c3;
   }
   function get modelName()
   {
      return this._lang.n;
   }
   function get ownerName()
   {
      if(this._sOwnerName == "-1" || this._sOwnerName == -1)
      {
         return this.api.lang.getText("UNKNOWN_OWNER");
      }
      return this._sOwnerName;
   }
   function set ownerName(sOwnerName)
   {
      this._sOwnerName = sOwnerName;
   }
   function get isMine()
   {
      return this._bOwnedByPlayerAccount;
   }
   function set isMine(bOwnedByPlayerAccount)
   {
      this._bOwnedByPlayerAccount = bOwnedByPlayerAccount;
   }
}
