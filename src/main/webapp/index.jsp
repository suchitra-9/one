<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>tiny frontend · clean & modern</title>
  <!-- minimal, expressive styling – no external dependencies -->
  <style>
    /* reset & base */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: system-ui, -apple-system, 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif;
      background: linear-gradient(145deg, #f7f9fc 0%, #e9eef3 100%);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 1.5rem;
      line-height: 1.5;
      color: #1e293b;
    }

    /* card – the whole frontend */
    .card {
      max-width: 700px;
      width: 100%;
      background: rgba(255, 255, 255, 0.75);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border-radius: 2.5rem;
      padding: 2.5rem 2rem;
      box-shadow: 0 25px 45px -12px rgba(0, 0, 0, 0.2),
                  inset 0 1px 2px rgba(255, 255, 255, 0.7);
      border: 1px solid rgba(255, 255, 255, 0.5);
      transition: transform 0.25s ease, box-shadow 0.3s ease;
    }

    .card:hover {
      transform: translateY(-4px);
      box-shadow: 0 35px 55px -15px rgba(0, 0, 0, 0.25),
                  inset 0 1px 2px rgba(255, 255, 255, 0.8);
    }

    /* header */
    .badge {
      display: inline-block;
      background: #2d3b4f;
      color: white;
      font-size: 0.7rem;
      font-weight: 600;
      letter-spacing: 0.06em;
      text-transform: uppercase;
      padding: 0.35rem 0.9rem;
      border-radius: 40px;
      margin-bottom: 1.5rem;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      border: 1px solid rgba(255, 255, 255, 0.2);
    }

    h1 {
      font-size: 2.6rem;
      font-weight: 700;
      letter-spacing: -0.02em;
      line-height: 1.2;
      margin-bottom: 1rem;
      background: linear-gradient(135deg, #1e2b3a 0%, #2c3e55 100%);
      -webkit-background-clip: text;
      background-clip: text;
      color: transparent;
    }

    .subhead {
      font-size: 1.1rem;
      color: #475569;
      margin-bottom: 2.25rem;
      border-left: 4px solid #94a3b8;
      padding-left: 1rem;
      font-weight: 400;
    }

    /* interactive area */
    .interactive-panel {
      background: #ffffffcc;
      border-radius: 1.8rem;
      padding: 1.8rem 1.5rem;
      margin-bottom: 2rem;
      border: 1px solid #ffffff;
      box-shadow: inset 0 1px 4px #e2e8f0, 0 8px 18px -10px rgba(0, 0, 0, 0.1);
    }

    .greeting-display {
      font-size: 1.5rem;
      font-weight: 600;
      color: #0f172a;
      margin-bottom: 1.25rem;
      display: flex;
      align-items: center;
      gap: 0.5rem;
      flex-wrap: wrap;
    }

    .greeting-icon {
      font-size: 2rem;
      line-height: 1;
      filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.1));
    }

    #messageBox {
      background: #f1f5f9;
      padding: 0.9rem 1.4rem;
      border-radius: 60px;
      color: #1e293b;
      font-weight: 500;
      border: 1px solid #e2e8f0;
      box-shadow: inset 0 1px 5px #cbd5e1;
      transition: all 0.2s ease;
      word-break: break-word;
    }

    .button-group {
      display: flex;
      gap: 1rem;
      flex-wrap: wrap;
      margin-top: 1.8rem;
    }

    .btn {
      background: #ffffff;
      border: 1px solid #cbd5e1;
      padding: 0.8rem 1.8rem;
      border-radius: 60px;
      font-weight: 550;
      font-size: 1rem;
      color: #1e293b;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.6rem;
      transition: all 0.18s ease;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03);
      flex: 1 0 auto;
      font-family: inherit;
    }

    .btn-primary {
      background: #1e293b;
      border-color: #0f172a;
      color: white;
      box-shadow: 0 6px 14px -6px #1e293b80;
    }

    .btn-primary:hover {
      background: #0f172a;
      transform: scale(1.02);
    }

    .btn-outline:hover {
      background: #f8fafc;
      border-color: #94a3b8;
      transform: scale(1.02);
    }

    .btn:active {
      transform: scale(0.98);
    }

    /* footer decoration */
    .footer-note {
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: 0.85rem;
      color: #64748b;
      margin-top: 1.2rem;
      padding-top: 1rem;
      border-top: 1px dashed #cbd5e1;
      flex-wrap: wrap;
      gap: 0.5rem;
    }

    .dot-indicator {
      display: inline-flex;
      align-items: center;
      gap: 0.4rem;
    }

    .dot {
      width: 9px;
      height: 9px;
      border-radius: 50%;
      background: #22c55e;
      box-shadow: 0 0 8px #22c55eaa;
      animation: pulse 1.8s infinite;
    }

    @keyframes pulse {
      0% { opacity: 0.8; transform: scale(1); }
      50% { opacity: 1; transform: scale(1.2); }
      100% { opacity: 0.8; transform: scale(1); }
    }

    /* mobile fine-tune */
    @media (max-width: 480px) {
      .card {
        padding: 1.8rem 1.3rem;
        border-radius: 2rem;
      }
      h1 {
        font-size: 2rem;
      }
      .btn {
        padding: 0.7rem 1rem;
        font-size: 0.9rem;
      }
      .greeting-display {
        font-size: 1.3rem;
      }
    }
  </style>
</head>
<body>
  <main class="card">
    <!-- small tag -->
    <span class="badge">frontend · minimal</span>

    <!-- main heading -->
    <h1>Hello, World 🌍</h1>

    <!-- subtitle -->
    <p class="subhead">A tiny interactive front-end — click, type, and enjoy.</p>

    <!-- interactive section -->
    <div class="interactive-panel">
      <div class="greeting-display">
        <span class="greeting-icon">✨</span>
        <span id="messageBox">ready</span>
      </div>

      <!-- buttons -->
      <div class="button-group">
        <button class="btn btn-primary" id="helloBtn">
          👋 Say hello
        </button>
        <button class="btn btn-outline" id="timeBtn">
          ⏱️ Show time
        </button>
        <button class="btn btn-outline" id="resetBtn">
          🔄 Reset
        </button>
      </div>
    </div>

    <!-- footer area with live status -->
    <div class="footer-note">
      <span class="dot-indicator">
        <span class="dot"></span> live interaction
      </span>
      <span>⚡ pure vanilla · no frameworks</span>
    </div>
  </main>

  <!-- small, clean script – all interactive logic -->
  <script>
    (function() {
      // DOM elements
      const messageBox = document.getElementById('messageBox');
      const helloBtn = document.getElementById('helloBtn');
      const timeBtn = document.getElementById('timeBtn');
      const resetBtn = document.getElementById('resetBtn');

      // default message
      const DEFAULT_MSG = 'ready';

      // helper: update message with smooth transition hint
      function setMessage(text, isTemporary = false) {
        messageBox.textContent = text;
        if (isTemporary) {
          // optional: we could add a subtle flash, but keep it simple
        }
      }

      // 1. hello button – friendly greeting
      helloBtn.addEventListener('click', () => {
        setMessage('👋 Hello, wonderful human!');
      });

      // 2. time button – live time (formatted)
      timeBtn.addEventListener('click', () => {
        const now = new Date();
        // simple, clean time format (hours:minutes:seconds)
        const timeString = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', second: '2-digit' });
        setMessage(`🕒 ${timeString}`);
      });

      // 3. reset button – back to default
      resetBtn.addEventListener('click', () => {
        setMessage(DEFAULT_MSG);
      });

      // extra tiny detail: if user double-clicks anywhere on the message, greet again
      // (adds a playful surprise)
      messageBox.addEventListener('dblclick', () => {
        setMessage('🎉 double-click surprise!');
        // auto reset after 1.2 seconds (optional)
        setTimeout(() => {
          if (messageBox.textContent === '🎉 double-click surprise!') {
            setMessage(DEFAULT_MSG);
          }
        }, 1200);
      });

      // keep everything clean and self-contained
      console.log('✨ tiny front-end ready');
    })();
  </script>
</body>
</html>
