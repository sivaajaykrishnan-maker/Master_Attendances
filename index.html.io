<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Master – Student Attendance Management</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@600;800&family=DM+Sans:wght@400;500;700&display=swap">
<style>
:root{--bg:#f6f5ff;--sf:#fff;--tx:#14123a;--mu:#6a6890;--ln:#e4e2f5;--ink:#14123a;--ub:#3b34ff;--ub2:#e9e8ff;--ye:#ffb629;--gr:#12b886;--rd:#ff5a4e;color-scheme:light dark;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){--bg:#0e0d26;--sf:#17153d;--tx:#f1f0ff;--mu:#a3a1cf;--ln:#2a2859;--ub2:#26237a}}
*{box-sizing:border-box;margin:0}html{scroll-behavior:smooth}
body{font:16px/1.5 "DM Sans",system-ui,sans-serif;background:var(--bg);color:var(--tx)}
h1,h2,h3,.logo,.stats b{font-family:"Bricolage Grotesque",system-ui,sans-serif;letter-spacing:-.02em;line-height:1.05}
.i{width:20px;height:20px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round;stroke-linejoin:round;flex:none}
button,input,select,textarea{font:inherit;color:inherit}button{cursor:pointer;border:0;background:none}
:focus-visible{outline:3px solid var(--ye);outline-offset:2px}
.btn{display:inline-flex;gap:.5rem;align-items:center;justify-content:center;padding:.75rem 1.2rem;border-radius:12px;font-weight:700;text-decoration:none;transition:transform .2s,box-shadow .2s,background .2s}
.btn:hover{transform:translateY(-2px)}.btn:active{transform:translateY(2px)}
.y{background:var(--ye);color:#14123a;box-shadow:0 5px 0 #c98700}.y:hover{box-shadow:0 7px 0 #c98700}.y:active{box-shadow:0 1px 0 #c98700}
.b{background:var(--ub);color:#fff}.g{background:var(--ub2);color:var(--tx)}
body.app #site{display:none}#app{display:none}body.app #app{display:grid}
/* landing */
.nav{position:sticky;top:env(safe-area-inset-top,0px);z-index:20;display:flex;align-items:center;gap:1.5rem;padding:.8rem clamp(1rem,5vw,4rem);background:#14123a;color:#fff}
.nav a:not(.btn){color:#c9c7f5;text-decoration:none}.nav a:hover{color:#fff}.sp{margin-left:auto}
.logo{display:flex;align-items:center;gap:.6rem;font-weight:800;font-size:1.4rem}
.mk{width:34px;height:34px;border-radius:10px;background:var(--ye);color:#14123a;display:grid;place-items:center}
.hero{position:relative;background:#14123a linear-gradient(rgba(255,255,255,.06) 1px,transparent 1px) 0 0/100% 44px;color:#fff;overflow:hidden}
.hero:before{content:"";position:absolute;left:clamp(.6rem,4vw,3rem);top:0;bottom:0;width:2px;background:rgba(255,90,78,.55)}
.hg{display:grid;grid-template-columns:1.1fr .9fr;gap:3rem;align-items:center;padding:clamp(3rem,8vw,6rem) clamp(1.6rem,6vw,4.5rem)}
.hero h1{font-size:clamp(2.7rem,6.2vw,5rem);font-weight:800;margin-bottom:1.2rem}
.hero p.lead{font-size:1.15rem;color:#c9c7f5;max-width:34em;margin-bottom:2rem}
.hero .btn.ln{border:1.5px solid rgba(255,255,255,.35);color:#fff}
.rise>*{animation:in .7s cubic-bezier(.2,.7,.2,1) both}.rise>*:nth-child(2){animation-delay:.1s}.rise>*:nth-child(3){animation-delay:.2s}
.demo{background:var(--sf);color:var(--tx);border-radius:22px;padding:1.3rem;box-shadow:0 30px 60px rgba(0,0,0,.4);transform:rotate(-1.5deg);animation:in .9s .25s both cubic-bezier(.2,.7,.2,1)}
.dh{display:flex;align-items:center;justify-content:space-between;margin-bottom:1rem}.dh h3{font-size:1.3rem}.dh small{color:var(--mu)}
.ring{position:relative;width:72px;height:72px}.ring svg{transform:rotate(-90deg)}.ring circle{fill:none;stroke-width:8}
.ring .t{stroke:var(--ub2)}.ring .v{stroke:var(--gr);stroke-linecap:round;stroke-dasharray:188.5;transition:stroke-dashoffset .6s}
.ring b{position:absolute;inset:0;display:grid;place-items:center;font-size:.95rem}
.hint{margin-top:.8rem;font-size:.85rem;color:var(--mu);text-align:center}
.sec{padding:clamp(3rem,7vw,5.5rem) clamp(1rem,5vw,4rem);max-width:1200px;margin:auto}
.sec h2{font-size:clamp(2rem,4vw,3rem);max-width:16em;margin-bottom:2.5rem}
.fts{display:grid;grid-template-columns:repeat(3,1fr);gap:2.5rem}
.ft{border-top:4px solid var(--c);padding-top:1.2rem}.ft .ic{width:44px;height:44px;border-radius:12px;background:var(--c);color:#fff;display:grid;place-items:center;margin-bottom:1rem}
.ft h3{font-size:1.4rem;margin-bottom:.5rem}.ft p{color:var(--mu)}
.cta{background:var(--ub);color:#fff}.cg{display:grid;grid-template-columns:1fr 1fr;gap:3rem;align-items:center}
.cta h2{margin-bottom:1rem}.ph{display:inline-flex;gap:.7rem;align-items:center;font:800 clamp(1.8rem,4vw,2.8rem) "Bricolage Grotesque",sans-serif;color:var(--ye);text-decoration:none}
.cta .f{background:var(--sf);color:var(--tx);padding:1.4rem;border-radius:20px}
footer{padding:2rem;text-align:center;color:var(--mu)}
/* forms */
.f{display:grid;gap:.9rem}.f label{display:grid;gap:.3rem;font-size:.85rem;font-weight:700;color:var(--mu)}.er{color:var(--rd);min-height:1.2em;font-size:.85rem}
.f input,.f select,.f textarea,.tb input,.tb select{width:100%;padding:.75rem 1rem;border-radius:12px;border:1.5px solid var(--ln);background:var(--sf);transition:border-color .2s,box-shadow .2s}
.f input:focus,.f textarea:focus,.tb input:focus,.tb select:focus{outline:0;border-color:var(--ub);box-shadow:0 0 0 4px rgba(59,52,255,.15)}
/* app */
#app{grid-template-columns:264px 1fr;min-height:100vh}
.side{background:#14123a;color:#fff;padding:1.2rem;display:flex;flex-direction:column;gap:.4rem;position:sticky;top:0;height:100vh;z-index:40;transition:transform .3s}
.side .logo{margin:.2rem .4rem 1.4rem}
.nv{display:flex;gap:.8rem;align-items:center;padding:.75rem 1rem;border-radius:12px;color:#b9b7ee;font-weight:500;text-align:left;width:100%;transition:.2s}
.nv:hover{background:rgba(255,255,255,.08);color:#fff}.nv.on{background:var(--ye);color:#14123a;font-weight:700}
.me{margin-top:auto;display:flex;gap:.7rem;align-items:center;padding:.7rem;border-radius:14px;background:rgba(255,255,255,.07);width:100%;text-align:left;color:#fff}
.me small{display:block;color:#b9b7ee}
.av{width:40px;height:40px;border-radius:50%;background:var(--c,var(--ub));color:#fff;display:grid;place-items:center;font-weight:700;font-size:.85rem;flex:none}
.main{padding:1.5rem clamp(1rem,3vw,2.5rem) 3rem;min-width:0}
.top{display:flex;align-items:center;gap:.8rem;margin-bottom:1.5rem}.top h2{font-size:clamp(1.7rem,3vw,2.3rem)}.top .sp{display:flex;gap:.6rem}
.icb{width:42px;height:42px;border-radius:12px;display:grid;place-items:center;background:var(--sf);border:1.5px solid var(--ln);transition:.2s}.icb:hover{border-color:var(--ub);color:var(--ub)}
.menu,.scrim{display:none}
.view{display:none}.view.on{display:block;animation:in .45s cubic-bezier(.2,.7,.2,1)}
@keyframes in{from{opacity:0;transform:translateY(14px)}}
.pn{background:var(--sf);border:1.5px solid var(--ln);border-radius:18px;padding:1.3rem}
.stats{display:grid;grid-template-columns:repeat(4,1fr)}.stats>div{padding:.3rem 1.3rem;border-left:1.5px solid var(--ln)}.stats>div:first-child{border:0;padding-left:.3rem}
.stats b{display:block;font-size:2.6rem;font-weight:800}.stats span{color:var(--mu);font-size:.9rem}
.two{display:grid;grid-template-columns:1.5fr 1fr;gap:1rem;margin-top:1rem}.pn h3{font-size:1.25rem}
.bars{display:flex;align-items:flex-end;gap:.7rem;height:190px;margin-top:1rem}
.bars div{flex:1;height:100%;display:flex;flex-direction:column;justify-content:flex-end;align-items:center;gap:.3rem;font-size:.8rem;color:var(--mu)}
.bars i{display:block;width:100%;height:0;border-radius:10px 10px 4px 4px;background:var(--ub);transition:height .9s cubic-bezier(.2,.8,.2,1)}.bars .td i{background:var(--ye)}
.low{list-style:none;padding:0}.low li{display:flex;align-items:center;gap:.7rem;padding:.6rem 0;border-bottom:1px solid var(--ln)}.low li:last-child{border:0}
.tb{display:flex;gap:.8rem;flex-wrap:wrap;margin-bottom:1rem}.tb .btn{padding:.7rem 1.1rem}
.sr{flex:1;min-width:200px;position:relative}.sr input{padding-left:2.7rem}.sr .i{position:absolute;left:.9rem;top:50%;transform:translateY(-50%);color:var(--mu)}
.tb select{width:auto}
.row{display:flex;align-items:center;gap:1rem;padding:.8rem 1rem;background:var(--sf);border:1.5px solid var(--ln);border-radius:16px;margin-bottom:.6rem;transition:.2s}
.row:hover{border-color:var(--ub);transform:translateX(4px)}.nm{flex:1;min-width:0}.nm small{display:block;color:var(--mu)}
.tag{padding:.15rem .65rem;border-radius:99px;background:var(--ub2);font-size:.8rem;font-weight:700}
.bar{width:110px;height:8px;background:var(--ub2);border-radius:9px;overflow:hidden}.bar i{display:block;height:100%;background:var(--gr);border-radius:9px}.bar.lo i{background:var(--rd)}
.pc{width:46px;text-align:right;font-weight:700}.pc.lo{color:var(--rd)}
.seg{display:flex;background:var(--ub2);border-radius:12px;padding:4px;gap:4px}.seg button{padding:.45rem .9rem;border-radius:9px;font-weight:700;color:var(--mu);transition:.2s}
.seg .p.on{background:var(--gr);color:#fff}.seg .a.on{background:var(--rd);color:#fff}
.del{color:var(--mu);padding:.5rem;border-radius:10px}.del:hover{color:var(--rd);background:rgba(255,90,78,.12)}
.empty{text-align:center;color:var(--mu);padding:2.5rem 1rem}
.pf{display:grid;grid-template-columns:270px 1fr;gap:1rem}.pf .big{width:96px;height:96px;font-size:1.8rem;margin:0 auto 1rem}
.pf .pn:first-child{text-align:center}.pf h3{font-size:1.5rem}.g2{display:grid;grid-template-columns:1fr 1fr;gap:.9rem}
dialog{margin:auto;border:0;border-radius:20px;padding:1.6rem;width:min(440px,92vw);background:var(--sf);color:var(--tx)}
dialog::backdrop{background:rgba(20,18,58,.6);backdrop-filter:blur(4px)}dialog[open]{animation:in .3s}dialog h3{font-size:1.5rem;margin-bottom:1rem}
.toast{position:fixed;bottom:calc(1.5rem + env(safe-area-inset-bottom,0px));left:50%;transform:translate(-50%,200%);background:#14123a;color:#fff;padding:.8rem 1.3rem;border-radius:12px;transition:transform .35s cubic-bezier(.2,.9,.3,1.2);z-index:60;border-left:4px solid var(--ye)}.toast.on{transform:translate(-50%,0)}
@media(max-width:900px){
.hg,.cg,.fts,.two,.pf{grid-template-columns:1fr}.demo{transform:none}.nav .hide{display:none}
#app{grid-template-columns:1fr}.side{position:fixed;left:0;top:0;bottom:0;width:272px;transform:translateX(-100%)}
body.nv-open .side{transform:none}body.nv-open .scrim{display:block;position:fixed;inset:0;background:rgba(0,0,0,.5);z-index:30}
.menu{display:grid}.stats{grid-template-columns:1fr 1fr;gap:1rem 0}.stats>div:nth-child(3){border-left:0;padding-left:.3rem}
.bar{display:none}.g2{grid-template-columns:1fr}}
@media(max-width:520px){.row.at{flex-wrap:wrap}.row.at .seg{width:100%}.row.at .seg button{flex:1}.tb select{flex:1}}
@media(prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}
</style>
</head>
<body>
<svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
<symbol id="grid" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></symbol>
<symbol id="users" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></symbol>
<symbol id="cs" viewBox="0 0 24 24"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></symbol>
<symbol id="user" viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></symbol>
<symbol id="search" viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35"/></symbol>
<symbol id="plus" viewBox="0 0 24 24"><path d="M12 5v14M5 12h14"/></symbol>
<symbol id="menu" viewBox="0 0 24 24"><path d="M3 12h18M3 6h18M3 18h18"/></symbol>
<symbol id="bell" viewBox="0 0 24 24"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9M13.7 21a2 2 0 0 1-3.4 0"/></symbol>
<symbol id="trash" viewBox="0 0 24 24"><path d="M3 6h18M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6M10 11v6M14 11v6"/></symbol>
<symbol id="chart" viewBox="0 0 24 24"><path d="M18 20V10M12 20V4M6 20v-6"/></symbol>
<symbol id="phone" viewBox="0 0 24 24"><path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3.1 19.5 19.5 0 0 1-6-6A19.8 19.8 0 0 1 2.1 4.2 2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1 1 .4 1.900.7 2.800a2 2 0 0 1-.4 2.100L8.100 9.900a16 16 0 0 0 6 6l1.300-1.300a2 2 0 0 1 2.100-.4c.9.3 1.800.6 2.800.7a2 2 0 0 1 1.700 2z"/></symbol>
<symbol id="back" viewBox="0 0 24 24"><path d="M19 12H5M12 19l-7-7 7-7"/></symbol>
<symbol id="ok" viewBox="0 0 24 24"><path d="M20 6L9 17l-5-5"/></symbol>
</defs></svg>

<!-- ============ LANDING ============ -->
<div id="site">
<header class="nav">
  <a class="logo" href="#"><span class="mk"><svg class="i"><use href="#ok"/></svg></span>Master</a>
  <a class="hide sp" href="#features">Features</a><a class="hide" href="#contact">Contact</a>
  <a class="hide" href="tel:9944767371">9944767371</a>
  <button class="btn y" data-open="ov" style="padding:.55rem 1rem">Open dashboard</button>
</header>
<section class="hero"><div class="hg">
  <div class="rise">
    <h1>Roll call, finished before the bell.</h1>
    <p class="lead">Master is the attendance register for teachers who would rather teach. Tap once per student, watch percentages update, and find any record in seconds.</p>
    <div style="display:flex;gap:1rem;flex-wrap:wrap"><button class="btn y" data-open="at">Take attendance</button><a class="btn ln" href="#features">See what’s inside</a></div>
  </div>
  <div class="demo" aria-label="Live demo">
    <div class="dh"><div><h3>Class 10-A</h3><small>Try it, tap a name</small></div>
      <div class="ring"><svg width="72" height="72" viewBox="0 0 72 72"><circle class="t" cx="36" cy="36" r="30"/><circle class="v" id="dv" cx="36" cy="36" r="30"/></svg><b id="dp">0%</b></div></div>
    <div id="dl"></div>
    <p class="hint">Percentages recalculate instantly.</p>
  </div>
</div></section>

<section class="sec" id="features">
  <h2>Everything a register does, minus the paper.</h2>
  <div class="fts">
    <div class="ft" style="--c:#3b34ff"><div class="ic"><svg class="i"><use href="#cs"/></svg></div><h3>One tap per student</h3><p>Present or absent, saved the moment you tap. No submit button and no lost registers.</p></div>
    <div class="ft" style="--c:#12b886"><div class="ic"><svg class="i"><use href="#chart"/></svg></div><h3>Percentages without a calculator</h3><p>Every student’s running attendance updates live, and anyone below 75% rises to your dashboard.</p></div>
    <div class="ft" style="--c:#e8590c"><div class="ic"><svg class="i"><use href="#search"/></svg></div><h3>Find any record fast</h3><p>Search by name or roll number, filter by class or status, and jump to any date.</p></div>
  </div>
</section>

<section class="cta" id="contact"><div class="sec cg">
  <div><h2>Want a walkthrough for your school?</h2><a class="ph" href="tel:9944767371"><svg class="i" style="width:34px;height:34px"><use href="#phone"/></svg>9944767371</a><p style="margin-top:.8rem;color:#d6d4ff">Call, or leave a note and we’ll ring you back.</p></div>
  <form class="f" id="cf" novalidate>
    <label>Your name<input id="cn" placeholder="e.g. Meera Krishnan"></label>
    <label>Email or phone<input id="cc" placeholder="How should we reach you?"></label>
    <label>Message<textarea id="cm" rows="3" placeholder="Tell us about your school"></textarea></label>
    <div class="er" id="ce"></div><button class="btn b">Request a call back</button>
  </form>
</div></section>
<footer>© 2026 Master. Attendance, made calm.</footer>
</div>

<!-- ============ DASHBOARD ============ -->
<div id="app">
<aside class="side">
  <div class="logo"><span class="mk"><svg class="i"><use href="#ok"/></svg></span>Master</div>
  <button class="nv on" data-go="ov"><svg class="i"><use href="#grid"/></svg>Overview</button>
  <button class="nv" data-go="st"><svg class="i"><use href="#users"/></svg>Students</button>
  <button class="nv" data-go="at"><svg class="i"><use href="#cs"/></svg>Attendance</button>
  <button class="nv" data-go="pf"><svg class="i"><use href="#user"/></svg>Profile</button>
  <button class="me" data-go="pf"><span class="av" id="sa"></span><span><b id="sn"></b><small id="sr"></small></span></button>
</aside>
<div class="scrim" id="scrim"></div>
<div class="main">
  <div class="top">
    <button class="icb menu" id="menu" aria-label="Menu"><svg class="i"><use href="#menu"/></svg></button>
    <h2 id="ttl">Overview</h2>
    <div class="sp"><button class="icb" id="bell" aria-label="Reminders"><svg class="i"><use href="#bell"/></svg></button><button class="icb" id="home" aria-label="Back to website"><svg class="i"><use href="#back"/></svg></button></div>
  </div>

  <section class="view on" id="v-ov">
    <p style="color:var(--mu);margin:-1rem 0 1.2rem" id="gr"></p>
    <div class="pn stats">
      <div><b id="s1">0</b><span>Students</span></div><div><b id="s2">0</b><span>Present today</span></div>
      <div><b id="s3">0</b><span>Absent today</span></div><div><b id="s4">0%</b><span>Overall attendance</span></div>
    </div>
    <div class="two">
      <div class="pn"><h3>Last 7 days</h3><div class="bars" id="bars"></div></div>
      <div class="pn"><h3>Below 75%</h3><ul class="low" id="low"></ul></div>
    </div>
    <button class="btn b" data-go="at" style="margin-top:1rem"><svg class="i"><use href="#cs"/></svg>Take today’s attendance</button>
  </section>

  <section class="view" id="v-st">
    <div class="tb">
      <div class="sr"><svg class="i"><use href="#search"/></svg><input id="q1" type="search" placeholder="Search name or roll number"></div>
      <select id="f1"></select>
      <button class="btn b" id="add"><svg class="i"><use href="#plus"/></svg>Add student</button>
    </div><div id="sl"></div>
  </section>

  <section class="view" id="v-at">
    <div class="tb">
      <input id="dt" type="date" style="width:auto" aria-label="Date">
      <div class="sr"><svg class="i"><use href="#search"/></svg><input id="q2" type="search" placeholder="Search students"></div>
      <select id="f2"><option value="">All statuses</option><option value="P">Present</option><option value="A">Absent</option><option value="U">Not marked</option></select>
      <button class="btn g" id="allp"><svg class="i"><use href="#ok"/></svg>Mark all present</button>
    </div><p id="sm" style="color:var(--mu);margin-bottom:.8rem"></p><div id="al"></div>
  </section>

  <section class="view" id="v-pf">
    <div class="pf">
      <div class="pn"><span class="av big" id="pa"></span><h3 id="pn"></h3><p style="color:var(--mu)" id="pr"></p><p style="margin-top:1rem" id="ps"></p></div>
      <form class="pn f" id="pform" novalidate>
        <div class="g2"><label>Full name<input id="p1"></label><label>Role<input id="p2"></label>
        <label>Email<input id="p3" type="email"></label><label>Phone<input id="p4" inputmode="tel"></label></div>
        <label>School<input id="p5"></label><div class="er" id="pe"></div>
        <button class="btn b" style="justify-self:start">Save profile</button>
      </form>
    </div>
  </section>
</div>
</div>

<dialog id="dlg"><h3>Add a student</h3>
  <form class="f" id="sf" novalidate>
    <label>Full name<input id="n1" placeholder="e.g. Aditi Verma"></label>
    <label>Roll number<input id="n2" placeholder="e.g. 109"></label>
    <label>Class<select id="n3"><option>10-A</option><option>10-B</option></select></label>
    <div class="er" id="se"></div>
    <div style="display:flex;gap:.7rem;justify-content:flex-end"><button type="button" class="btn g" id="cx">Cancel</button><button class="btn b">Register</button></div>
  </form>
</dialog>
<div class="toast" id="toast" role="status"></div>

<script>
const $=s=>document.querySelector(s),$$=s=>[...document.querySelectorAll(s)];
const esc=s=>String(s).replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
const ymd=d=>d.getFullYear()+"-"+String(d.getMonth()+1).padStart(2,"0")+"-"+String(d.getDate()).padStart(2,"0");
const ago=n=>{const d=new Date();d.setDate(d.getDate()-n);return d};
const COL=["#3b34ff","#12b886","#e8590c","#a21caf","#0891b2","#d6336c"];
const ini=n=>n.split(" ").map(w=>w[0]).slice(0,2).join("").toUpperCase();
const avt=s=>`<span class="av" style="--c:${COL[s.id%6]}">${esc(ini(s.name))}</span>`;
const store={get(k,d){try{const v=localStorage.getItem(k);return v?JSON.parse(v):d}catch(e){return d}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch(e){}}};
const save=()=>{store.set("m_st",S.st);store.set("m_at",S.at);store.set("m_pf",S.pf)};
let tt;const toast=m=>{const t=$("#toast");t.textContent=m;t.classList.add("on");clearTimeout(tt);tt=setTimeout(()=>t.classList.remove("on"),2400)};

/* ---- data (saved in localStorage) ---- */
const S={st:store.get("m_st",null),at:store.get("m_at",null),pf:store.get("m_pf",{name:"Meera Krishnan",role:"Class teacher",email:"meera@school.edu",phone:"",school:"Greenfield Higher Secondary"})};
if(!S.st||!S.at){
  const N=["Aarav Nair","Diya Menon","Karthik Raja","Ishita Sharma","Rohan Iyer","Sana Fathima","Vikram Das","Meghna Pillai"],C=["10-A","10-A","10-B","10-A","10-B","10-B","10-A","10-B"],R=[96,91,72,88,64,94,79,85];
  S.st=N.map((n,i)=>({id:i+1,name:n,roll:String(101+i),cls:C[i]}));S.at={};
  for(let d=0;d<14;d++){const o={};S.st.forEach((s,i)=>{if(d===0&&i>4)return;o[s.id]=(i*37+d*53)%100<R[i]?"P":"A"});S.at[ymd(ago(d))]=o}
  save();
}
const today=()=>S.at[ymd(new Date())]||{};
function stat(id){let p=0,t=0;for(const k in S.at){const v=S.at[k][id];if(v){t++;if(v==="P")p++}}return{p,t,pc:t?Math.round(p/t*100):0}}

/* ---- views ---- */
const T={ov:"Overview",st:"Students",at:"Attendance",pf:"Profile"};let view="ov";
function go(v,anim=true){view=v;$$(".view").forEach(e=>e.classList.toggle("on",e.id==="v-"+v));$$(".nv").forEach(b=>b.classList.toggle("on",b.dataset.go===v));$("#ttl").textContent=T[v];document.body.classList.remove("nv-open");render(anim);scrollTo(0,0)}
function openApp(v){document.body.classList.add("app");location.hash="dashboard";go(v)}
function render(anim){ov(anim);stu();att();prof()}

function count(el,to,suf=""){if(!anim0){el.textContent=to+suf;return}const t0=performance.now();(function f(t){const k=Math.min(1,(t-t0)/800);el.textContent=Math.round(to*(1-Math.pow(1-k,3)))+suf;if(k<1)requestAnimationFrame(f)})(t0)}
let anim0=true;
function ov(anim){
  anim0=anim;const td=today();let P=0,A=0,tp=0,tt2=0;
  S.st.forEach(s=>{if(td[s.id]==="P")P++;if(td[s.id]==="A")A++;const x=stat(s.id);tp+=x.p;tt2+=x.t});
  count($("#s1"),S.st.length);count($("#s2"),P);count($("#s3"),A);count($("#s4"),tt2?Math.round(tp/tt2*100):0,"%");
  const h=new Date().getHours();$("#gr").textContent=(h<12?"Good morning":h<17?"Good afternoon":"Good evening")+", "+S.pf.name.split(" ")[0]+". Here’s your class today.";
  $("#bars").innerHTML=[6,5,4,3,2,1,0].map(n=>{const r=S.at[ymd(ago(n))]||{};let p=0,t=0;S.st.forEach(s=>{if(r[s.id]){t++;if(r[s.id]==="P")p++}});const v=t?Math.round(p/t*100):0;
    return `<div class="${n?"":"td"}"><span>${t?v+"%":"–"}</span><i data-h="${v*1.15}"></i><em style="font-style:normal">${ago(n).toLocaleDateString("en-IN",{weekday:"short"})}</em></div>`}).join("");
  requestAnimationFrame(()=>requestAnimationFrame(()=>$$("#bars i").forEach(i=>i.style.height=i.dataset.h+"px")));
  const low=S.st.map(s=>({s,...stat(s.id)})).filter(x=>x.t&&x.pc<75).sort((a,b)=>a.pc-b.pc);
  $("#low").innerHTML=low.length?low.map(x=>`<li>${avt(x.s)}<div class="nm"><b>${esc(x.s.name)}</b><small>Roll ${esc(x.s.roll)}</small></div><b class="pc lo">${x.pc}%</b></li>`).join(""):`<li class="empty" style="width:100%">Everyone is at 75% or above.</li>`;
  $("#sa").textContent=$("#pa").textContent=ini(S.pf.name);$("#sn").textContent=S.pf.name;$("#sr").textContent=S.pf.role;
}
function stu(){
  const cl=[...new Set(S.st.map(s=>s.cls))].sort(),f=$("#f1"),cur=f.value;
  f.innerHTML='<option value="">All classes</option>'+cl.map(c=>`<option>${esc(c)}</option>`).join("");f.value=cl.includes(cur)?cur:"";
  const q=$("#q1").value.trim().toLowerCase();
  const l=S.st.filter(s=>(!f.value||s.cls===f.value)&&(s.name.toLowerCase().includes(q)||s.roll.toLowerCase().includes(q)));
  $("#sl").innerHTML=l.length?l.map(s=>{const x=stat(s.id),lo=x.t&&x.pc<75;return `<div class="row">${avt(s)}<div class="nm"><b>${esc(s.name)}</b><small>Roll ${esc(s.roll)}</small></div><span class="tag">${esc(s.cls)}</span><div class="bar ${lo?"lo":""}"><i style="width:${x.pc}%"></i></div><span class="pc ${lo?"lo":""}">${x.t?x.pc+"%":"–"}</span><button class="del" data-del="${s.id}" aria-label="Delete ${esc(s.name)}"><svg class="i"><use href="#trash"/></svg></button></div>`}).join(""):`<div class="empty">${S.st.length?"No student matches your search.":"No students yet. Add your first one."}</div>`;
}
function att(){
  const d=$("#dt").value;if(!d){$("#dt").value=ymd(new Date());return att()}
  const r=S.at[d]||{},q=$("#q2").value.trim().toLowerCase(),f=$("#f2").value;
  const l=S.st.filter(s=>(s.name.toLowerCase().includes(q)||s.roll.toLowerCase().includes(q))&&(!f||(f==="U"?!r[s.id]:r[s.id]===f)));
  let P=0,A=0;S.st.forEach(s=>{if(r[s.id]==="P")P++;if(r[s.id]==="A")A++});
  $("#sm").textContent=`${P} present, ${A} absent, ${S.st.length-P-A} not marked`;
  $("#al").innerHTML=l.length?l.map(s=>`<div class="row at">${avt(s)}<div class="nm"><b>${esc(s.name)}</b><small>Roll ${esc(s.roll)} · ${esc(s.cls)}</small></div><div class="seg"><button class="p ${r[s.id]==="P"?"on":""}" data-id="${s.id}" data-v="P">Present</button><button class="a ${r[s.id]==="A"?"on":""}" data-id="${s.id}" data-v="A">Absent</button></div></div>`).join(""):`<div class="empty">No students to show.</div>`;
}
function prof(){const p=S.pf;["name","role","email","phone","school"].forEach((k,i)=>$("#p"+(i+1)).value=p[k]);
  $("#pn").textContent=p.name;$("#pr").textContent=p.role+" at "+p.school;
  let tp=0,t=0;S.st.forEach(s=>{const x=stat(s.id);tp+=x.p;t+=x.t});$("#ps").textContent=`${S.st.length} students, ${t?Math.round(tp/t*100):0}% overall attendance`}

/* ---- events ---- */
document.addEventListener("click",e=>{
  const g=e.target.closest("[data-go]");if(g)return go(g.dataset.go);
  const o=e.target.closest("[data-open]");if(o)return openApp(o.dataset.open);
  const m=e.target.closest("[data-v]");if(m){const d=$("#dt").value;(S.at[d]=S.at[d]||{})[m.dataset.id]=m.dataset.v;save();att();ov(false);return}
  const x=e.target.closest("[data-del]");if(x){const s=S.st.find(s=>s.id==x.dataset.del);if(confirm("Delete "+s.name+" and their attendance records?")){S.st=S.st.filter(t=>t!==s);for(const k in S.at)delete S.at[k][s.id];save();render(false);toast("Student removed")}}
});
$("#menu").onclick=()=>document.body.classList.add("nv-open");$("#scrim").onclick=()=>document.body.classList.remove("nv-open");
$("#home").onclick=()=>{document.body.classList.remove("app");location.hash="";scrollTo(0,0)};
$("#bell").onclick=()=>{const n=S.st.filter(s=>{const x=stat(s.id);return x.t&&x.pc<75}).length,u=S.st.filter(s=>!today()[s.id]).length;toast(`${u} not marked today, ${n} below 75%`)};
["#q1","#f1"].forEach(s=>$(s).oninput=stu);["#q2","#f2","#dt"].forEach(s=>$(s).oninput=att);
$("#allp").onclick=()=>{const d=$("#dt").value;S.at[d]=S.at[d]||{};S.st.forEach(s=>{if(!S.at[d][s.id])S.at[d][s.id]="P"});save();att();ov(false);toast("Everyone unmarked is now present")};
$("#add").onclick=()=>{$("#sf").reset();$("#se").textContent="";$("#dlg").showModal();$("#n1").focus()};$("#cx").onclick=()=>$("#dlg").close();
$("#sf").onsubmit=e=>{e.preventDefault();const n=$("#n1").value.trim(),r=$("#n2").value.trim(),er=$("#se");
  if(n.length<2)return er.textContent="Enter the student’s full name.";if(!r)return er.textContent="Enter a roll number.";
  if(S.st.some(s=>s.roll.toLowerCase()===r.toLowerCase()))return er.textContent="Roll number "+r+" is already registered.";
  S.st.push({id:Date.now(),name:n,roll:r,cls:$("#n3").value});save();$("#dlg").close();render(false);toast(n+" registered")};
$("#pform").onsubmit=e=>{e.preventDefault();const v=[1,2,3,4,5].map(i=>$("#p"+i).value.trim());
  if(!v[0])return $("#pe").textContent="Your name can’t be empty.";if(v[2]&&!/^\S+@\S+\.\S+$/.test(v[2]))return $("#pe").textContent="Enter a valid email address.";
  $("#pe").textContent="";["name","role","email","phone","school"].forEach((k,i)=>S.pf[k]=v[i]);save();render(false);toast("Profile saved")};
$("#cf").onsubmit=e=>{e.preventDefault();if(!$("#cn").value.trim()||!$("#cc").value.trim())return $("#ce").textContent="Add your name and a way to reach you.";
  $("#ce").textContent="";e.target.reset();toast("Thanks, we’ll call you back soon")};
window.onhashchange=()=>{const a=location.hash==="#dashboard";document.body.classList.toggle("app",a);if(a)go(view,false)};

/* ---- landing demo ---- */
const D=[["Aarav Nair",1],["Diya Menon",1],["Karthik Raja",0],["Ishita Sharma",1],["Rohan Iyer",1]];
function demo(){$("#dl").innerHTML=D.map((d,i)=>`<div class="row at" style="cursor:pointer" data-d="${i}"><span class="av" style="--c:${COL[i]}">${ini(d[0])}</span><div class="nm"><b>${d[0]}</b></div><span class="tag" style="background:${d[1]?"#dcf7ee;color:#0b7a58":"#ffe4e1;color:#c92a1d"}">${d[1]?"Present":"Absent"}</span></div>`).join("");
  const p=D.filter(d=>d[1]).length;$("#dp").textContent=Math.round(p/D.length*100)+"%";$("#dv").style.strokeDashoffset=188.5*(1-p/D.length)}
$("#dl").onclick=e=>{const r=e.target.closest("[data-d]");if(r){D[r.dataset.d][1]^=1;demo()}};demo();
if(location.hash==="#dashboard"){document.body.classList.add("app");go("ov")}
</script>
</body>
</html>
