<style>
.go-back {
  position: fixed;
  top: 12px;
  left: 12px;
  z-index: 9999;
  background: linear-gradient(135deg, #ff80aa, #ffb6d5);
  color: #fff;
  border: none;
  border-radius: 24px;
  padding: 10px 16px;
  font-weight: 700;
  font-size: 14px;
  cursor: pointer;
  box-shadow: 0 4px 10px rgba(0,0,0,.1);
}
.go-back:hover { background: #d63384 }
</style>
<button class="go-back" onclick="(function(){ if(window.history.length>1){ history.back(); } else { window.location.href='home'; } })();">Go Back</button>

