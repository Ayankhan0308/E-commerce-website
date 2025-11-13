<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Login ? E-commerce</title>
  <style>
    :root{
      --bg1:#0f172a; /* deep navy */
      --bg2:#0b2545; /* slightly lighter */
      --card:#0f172a22;
      --accent:#7c3aed; /* violet */
      --accent-2:#06b6d4; /* teal */
      --glass: rgba(255,255,255,0.06);
      --glass-2: rgba(255,255,255,0.03);
      --text:#e6eef8;
    }
    *{box-sizing:border-box}
    html,body{height:100%;margin:0;font-family:Inter,ui-sans-serif,system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial}
    body{
      background: radial-gradient(800px 400px at 10% 10%, rgba(124,58,237,0.12), transparent),
                  radial-gradient(600px 300px at 90% 90%, rgba(6,182,212,0.08), transparent),
                  linear-gradient(180deg,var(--bg1),var(--bg2));
      color:var(--text);
      display:flex;align-items:center;justify-content:center;padding:32px;
    }

    .container{
      width:100%;max-width:980px;display:grid;grid-template-columns:1fr 420px;gap:32px;align-items:center;
    }

    .hero{
      padding:28px;border-radius:20px;background:linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      box-shadow: 0 8px 30px rgba(2,6,23,0.6), inset 0 1px 0 rgba(255,255,255,0.02);
      backdrop-filter: blur(6px);
      min-height:360px;display:flex;flex-direction:column;justify-content:center;
    }
    .logo{display:flex;align-items:center;gap:12px}
    .logo .mark{width:56px;height:56px;border-radius:12px;background:linear-gradient(135deg,var(--accent),var(--accent-2));display:grid;place-items:center;font-weight:700;color:white;box-shadow:0 6px 20px rgba(12,8,38,0.6)}
    h1{margin:10px 0 6px;font-size:28px;letter-spacing:-0.4px}
    p.lead{opacity:0.9;margin:0 0 16px}

    .features{display:flex;gap:12px;flex-wrap:wrap}
    .feature{background:var(--glass);padding:10px 12px;border-radius:12px;font-size:13px;display:flex;gap:10px;align-items:center}

    /* Card / Form */
    .card{
      border-radius:20px;padding:26px;background:linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));box-shadow:0 10px 40px rgba(2,6,23,0.6);backdrop-filter: blur(8px);
    }
    form{display:flex;flex-direction:column;gap:12px}
    label{font-size:13px;opacity:0.9}
    .input{
      background:var(--glass-2);border:1px solid rgba(255,255,255,0.03);padding:12px 14px;border-radius:10px;color:var(--text);outline:none;font-size:15px;transition:transform .12s, box-shadow .12s;
    }
    .input:focus{box-shadow:0 6px 18px rgba(12,8,38,0.5);transform:translateY(-2px)}
    .row{display:flex;gap:12px}
    .btn{
      margin-top:6px;padding:12px 16px;border-radius:12px;border:0;font-weight:600;font-size:15px;cursor:pointer;background:linear-gradient(90deg,var(--accent),var(--accent-2));color:white;box-shadow:0 8px 30px rgba(124,58,237,0.18), inset 0 -3px 8px rgba(0,0,0,0.15);
    }
    .btn:active{transform:translateY(1px)}

    .tiny{font-size:13px;opacity:0.85}
    .muted{opacity:0.7}

    .or{display:flex;align-items:center;gap:10px;margin:10px 0}
    .or span{opacity:0.6}
    .rule{height:1px;background:linear-gradient(90deg, rgba(255,255,255,0.02), rgba(255,255,255,0.03));flex:1;border-radius:2px}

    .socials{display:flex;gap:8px}
    .social{padding:10px;border-radius:10px;background:var(--glass);display:grid;place-items:center;width:44px;height:44px}

    .note{margin-top:6px; font-size:13px; color: #bcd6ee}

    /* success overlay */
    .overlay{position:fixed;inset:0;display:grid;place-items:center;background:rgba(2,6,23,0.6);z-index:60;visibility:hidden;opacity:0;transition:opacity .28s, visibility .28s}
    .overlay.show{visibility:visible;opacity:1}
    .success-card{background:linear-gradient(180deg, rgba(255,255,255,0.03), rgba(255,255,255,0.02));padding:28px;border-radius:14px;display:flex;flex-direction:column;align-items:center;gap:16px;min-width:320px}
    .check{width:92px;height:92px;border-radius:50%;display:grid;place-items:center;background:linear-gradient(135deg,var(--accent),var(--accent-2));box-shadow:0 12px 40px rgba(12,8,38,0.5)}
    .check svg{width:52px;height:52px;transform:scale(0);animation:pop .45s forwards .12s}
    @keyframes pop{to{transform:scale(1)}}

    @media (max-width:880px){
      .container{grid-template-columns:1fr;max-width:520px}
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="hero">
      <div class="logo">
        <div class="mark">S</div>
        <div>
          <div style="font-size:12px;opacity:0.8">E-commerce</div>
          <div style="font-weight:600">Beautiful login experience</div>
        </div>
      </div>

      <h1>Welcome back</h1>
      <p class="lead">Sign in to continue to your dashboard. Fast, secure and delightfully designed.</p>

      <div class="features" aria-hidden>
        <div class="feature"> Secure session</div>
        <div class="feature"> Instant access</div>
        <div class="feature"> Smooth animations</div>
      </div>

      <div style="margin-top:20px;" class="muted tiny">Tip: Try any username and click Login to see the success screen.</div>
    </div>

    <div class="card">
      <form id="loginForm" autocomplete="off">
        <div>
          <label for="user">Email or username</label>
          <input id="user" class="input" type="text" placeholder="you@domain.com or yourname" required>
        </div>

        <div>
          <label for="pass">Password</label>
          <div style="position:relative">
            <input id="pass" class="input" type="password" placeholder="Enter password" required>
            <button id="toggle" type="button" title="Show password" style="position:absolute;right:8px;top:8px;padding:6px;border-radius:8px;border:0;background:transparent;color:var(--text);cursor:pointer">??</button>
          </div>
        </div>

        <div class="row" style="align-items:center;justify-content:space-between">
          <label style="display:flex;gap:8px;align-items:center"><input id="remember" type="checkbox"> <span class="tiny">Remember me</span></label>
          <a href="#" class="tiny muted">Forgot?</a>
        </div>

        <button class="btn" id="loginBtn">Sign in</button>

        <div class="or"><div class="rule"></div><span>or continue with</span><div class="rule"></div></div>

        <div class="socials">
          <div class="social" title="Sign in with Google">Google</div>
          <div class="social" title="Sign in with GitHub">Github</div>
          <div class="social" title="Sign in with Microsoft">Microsoft</div>
        </div>
        <center> <a href="home.jsp">Back</a> </center>
        <div class="note">By continuing you agree to our <a style="color:inherit;text-decoration:underline">Terms</a> and <a style="color:inherit;text-decoration:underline">Privacy</a>.</div>
      </form>
    </div>
  </div>

  <!-- Success Overlay -->
  <div class="overlay" id="overlay" role="dialog" aria-modal="true">
    <div class="success-card" role="document">
      <div class="check" aria-hidden>
        <!-- animated check SVG -->
        <svg viewBox="0 0 52 52" xmlns="http://www.w3.org/2000/svg">
          <path fill="none" stroke="white" stroke-width="4" stroke-linecap="round" stroke-linejoin="round" d="M14 27l8 8 16-20" stroke-dasharray="48" stroke-dashoffset="48">
            <animate attributeName="stroke-dashoffset" from="48" to="0" dur="0.6s" begin="pop.begin" fill="freeze" />
          </path>
        </svg>
      </div>
      <div style="text-align:center">
        <div style="font-size:18px;font-weight:700">Successfully logged in</div>
        <div class="tiny" style="opacity:0.9">Welcome back ? redirecting to your dashboard...</div>
      </div>
      <button class="btn" id="closeSuccess" style="width:160px"  onclick="home.jsp">Continue</button>
      
    </div>
  </div>

  <script>
    const form = document.getElementById('loginForm');
    const overlay = document.getElementById('overlay');
    const loginBtn = document.getElementById('loginBtn');
    const closeSuccess = document.getElementById('closeSuccess');
    const toggle = document.getElementById('toggle');
    const pass = document.getElementById('pass');

    toggle.addEventListener('click', ()=>{
      if(pass.type === 'password'){ pass.type = 'text'; toggle.textContent = '?'; toggle.title = 'Hide password'; }
      else{ pass.type = 'password'; toggle.textContent = '??'; toggle.title = 'Show password'; }
    });

    form.addEventListener('submit', e => {
      e.preventDefault();
      // simple micro-interaction to simulate processing
      loginBtn.disabled = true;
      const originalText = loginBtn.textContent;
      loginBtn.textContent = 'Signing in...';

      setTimeout(()=>{
        loginBtn.textContent = originalText;
        loginBtn.disabled = false;

        // show success overlay
        overlay.classList.add('show');

        // small accessibility focus trap
        closeSuccess.focus();
      }, 700);
    });

    closeSuccess.addEventListener('click', ()=>{
      overlay.classList.remove('show');
      window.location.href = "home.jsp";
      // optionally: clear form or redirect
      // window.location.href = '/dashboard';
    });

    // allow Enter key on overlay to close
    overlay.addEventListener('keydown', (e)=>{
      if(e.key === 'Enter' || e.key === 'Escape'){
        overlay.classList.remove('show');
      }
    });

    // allow clicking outside success card to close
    overlay.addEventListener('click', (e)=>{
      if(e.target === overlay){ overlay.classList.remove('show'); }
    });
  </script>
</body>
</html>
