class dofus.graphics.gapi.ui.HintCluster
{
   var _aHints;
   var _bOwnTarget;
   var _gapi;
   var _mcTarget;
   var _nCellX;
   var _nCellY;
   var _nCenterX;
   var _nCenterY;
   var _nSpreadRadius;
   var onOut;
   var onOver;
   static var SPREAD_RATIO = 0.8;
   static var TWEEN_DURATION = 0.25;
   var _bExpanded = false;
   var _aTweens = [];
   function HintCluster(gapi, mcTarget_, aHints, nCellWidth, nCellHeight, nCellX, nCellY)
   {
      this._gapi = gapi;
      this._mcTarget = mcTarget_;
      this._nCellX = nCellX;
      this._nCellY = nCellY;
      this._nCenterX = this._mcTarget._x;
      this._nCenterY = this._mcTarget._y;
      this._nSpreadRadius = dofus.graphics.gapi.ui.HintCluster.SPREAD_RATIO * Math.min(nCellWidth,nCellHeight);
      aHints.sort(dofus.graphics.gapi.ui.HintCluster.sortByDepthDesc);
      this._aHints = aHints;
      this._bOwnTarget = this._mcTarget != this._aHints[0];
      if(this._bOwnTarget)
      {
         this.drawTarget(nCellWidth,nCellHeight);
      }
      else
      {
         this._mcTarget.enabled = true;
      }
      var self = this;
      this._mcTarget.onRollOver = function()
      {
         self.over();
      };
      this._mcTarget.onRollOut = function()
      {
         self.out();
      };
      this._mcTarget.onDragOut = function()
      {
         self.out();
      };
      this._mcTarget.onReleaseOutside = function()
      {
         self.out();
      };
      this._mcTarget.onDragOver = function()
      {
         self.over();
      };
   }
   function get hints()
   {
      return this._aHints;
   }
   static function sortByDepthDesc(mcA, mcB)
   {
      if(mcA._parent.getDepth() != mcB._parent.getDepth())
      {
         return mcB._parent.getDepth() - mcA._parent.getDepth();
      }
      return mcB.getDepth() - mcA.getDepth();
   }
   function drawTarget(nCellWidth, nCellHeight)
   {
      var _loc4_ = nCellWidth / 2;
      var _loc5_ = nCellHeight / 2;
      this._mcTarget.beginFill(0,0);
      this._mcTarget.moveTo(- _loc4_,- _loc5_);
      this._mcTarget.lineTo(_loc4_,- _loc5_);
      this._mcTarget.lineTo(_loc4_,_loc5_);
      this._mcTarget.lineTo(- _loc4_,_loc5_);
      this._mcTarget.lineTo(- _loc4_,- _loc5_);
      this._mcTarget.endFill();
      var _loc6_ = 0;
      while(_loc6_ < this._aHints.length)
      {
         this._aHints[_loc6_].enabled = false;
         delete this._aHints[_loc6_].onRollOver;
         delete this._aHints[_loc6_].onRollOut;
         _loc6_ = _loc6_ + 1;
      }
   }
   function tweenHints(easeType, bSpread)
   {
      this.stopTweens();
      var _loc4_ = this._aHints.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = this._nCenterX;
         _loc7_ = this._nCenterY;
         if(bSpread)
         {
            _loc8_ = Math.PI + _loc5_ * (2 * Math.PI) / _loc4_;
            _loc6_ += Math.cos(_loc8_) * this._nSpreadRadius;
            _loc7_ += Math.sin(_loc8_) * this._nSpreadRadius;
         }
         this._aTweens.push(ank.utils.TweenAnimation.horizontal(this._aHints[_loc5_],easeType,this._aHints[_loc5_]._x,_loc6_,dofus.graphics.gapi.ui.HintCluster.TWEEN_DURATION,true));
         this._aTweens.push(ank.utils.TweenAnimation.vertical(this._aHints[_loc5_],easeType,this._aHints[_loc5_]._y,_loc7_,dofus.graphics.gapi.ui.HintCluster.TWEEN_DURATION,true));
         _loc5_ = _loc5_ + 1;
      }
   }
   function stopTweens()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aTweens.length)
      {
         mx.transitions.Tween(this._aTweens[_loc2_]).stop();
         _loc2_ = _loc2_ + 1;
      }
      this._aTweens = [];
   }
   function over()
   {
      if(this._bExpanded)
      {
         return undefined;
      }
      this._bExpanded = true;
      if(this.onOver != undefined)
      {
         this.onOver();
      }
      var _loc2_ = "[" + this._nCellX + ", " + this._nCellY + "] ";
      var _loc3_ = 0;
      while(_loc3_ < this._aHints.length)
      {
         _loc2_ += this._aHints[_loc3_].oHint.name + (_loc3_ >= this._aHints.length - 1 ? "" : ",\n");
         _loc3_ = _loc3_ + 1;
      }
      this._gapi.showTooltip(_loc2_);
      if(this._aHints.length >= 2)
      {
         this.tweenHints(mx.transitions.easing.Back.easeOut,true);
      }
   }
   function out()
   {
      if(!this._bExpanded)
      {
         return undefined;
      }
      this._bExpanded = false;
      if(this.onOut != undefined)
      {
         this.onOut();
      }
      if(this._aHints.length >= 2)
      {
         this.tweenHints(mx.transitions.easing.Regular.easeInOut,false);
      }
   }
   function destroy()
   {
      if(this._bExpanded)
      {
         this._gapi.hideTooltip();
      }
      this.stopTweens();
      var _loc2_ = 0;
      while(_loc2_ < this._aHints.length)
      {
         if(!(this._aHints[_loc2_].oHint.x != this._nCellX || this._aHints[_loc2_].oHint.y != this._nCellY))
         {
            this._aHints[_loc2_]._x = this._nCenterX;
            this._aHints[_loc2_]._y = this._nCenterY;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(this._bOwnTarget)
      {
         this._mcTarget.removeMovieClip();
      }
   }
}
