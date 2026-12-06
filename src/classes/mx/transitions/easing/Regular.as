class mx.transitions.easing.Regular
{
   function Regular()
   {
   }
   static function easeIn(t__, b_, c, d_)
   {
      return c * (t__ /= d_) * t__ + b_;
   }
   static function easeOut(t__, b_, c, d_)
   {
      return (- c) * (t__ /= d_) * (t__ - 2) + b_;
   }
   static function easeInOut(t__, b_, c, d_)
   {
      if((t__ /= d_ / 2) < 1)
      {
         return c / 2 * t__ * t__ + b_;
      }
      return (- c) / 2 * ((t__ = t__ - 1) * (t__ - 2) - 1) + b_;
   }
}
