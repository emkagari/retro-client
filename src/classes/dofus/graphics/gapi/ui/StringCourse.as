class dofus.graphics.gapi.ui.StringCourse extends dofus.graphics.gapi.core.DofusAdvancedComponent
{
   var _bFilters;
   var _colors;
   var _lblLevel;
   var _lblName;
   var _ldrStringCourse;
   var _mcAnim;
   var _nGfxID;
   var _nGlowFilter;
   var _sGfx;
   var _sName;
   var addToQueue;
   var unloadThis;
   static var CLASS_NAME = "StringCourse";
   function StringCourse()
   {
      super();
   }
   function set name(sName)
   {
      this._sName = sName;
   }
   function set level(nStringCourseLevel)
   {
      this._bFilters = nStringCourseLevel;
   }
   function set gfx(sGfx)
   {
      this._sGfx = sGfx;
   }
   function set colors(aColors)
   {
      this._colors = aColors;
   }
   function set glowFilter(nGlowFilter)
   {
      this._nGlowFilter = nGlowFilter;
   }
   function set gfxID(nGfxID)
   {
      this._nGfxID = nGfxID;
   }
   function init()
   {
      super.init(false,dofus.graphics.gapi.ui.StringCourse.CLASS_NAME);
   }
   function createChildren()
   {
      this.addToQueue({object:this,method:this.loadContent});
   }
   function loadContent()
   {
      this._ldrStringCourse.addEventListener("error",this);
      this._ldrStringCourse.addEventListener("complete",this);
      this._ldrStringCourse.contentPath = this._sGfx;
   }
   function unloadContent()
   {
      this._ldrStringCourse.contentPath = "";
      this._lblName.text = "";
      this._lblLevel.text = "";
   }
   function complete(oEvent)
   {
      this._lblName.text = this._sName;
      this._lblLevel.text = this._bFilters;
      var ref = this;
      this._ldrStringCourse.content.stringCourseColor = function(mc_, nStringCourseColor)
      {
         dofus.managers.ColorsManager.getInstance().applyColor(mc_,ref._colors[nStringCourseColor]);
      };
      var _loc3_;
      if(this._nGlowFilter != undefined && this._nGlowFilter != "")
      {
         _loc3_ = Number("0x" + this._nGlowFilter);
         this._ldrStringCourse.filters = [new flash.filters.GlowFilter(_loc3_,1,10,10,1.5)];
      }
      this._mcAnim.play();
   }
   function error(oEvent)
   {
      this.unloadThis();
   }
}
