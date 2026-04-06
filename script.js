const app = document.getElementById('app');
const t1Name = document.getElementById('t1-name');
const t1Score = document.getElementById('t1-score');
const t2Name = document.getElementById('t2-name');
const t2Score = document.getElementById('t2-score');
const killfeed = document.getElementById('killfeed');
const countdownOverlay = document.getElementById('countdown-overlay');
const countdownNumber = document.getElementById('countdown-number');

window.addEventListener('message', function(event) {
    const data = event.data;

    if (data.action === 'toggleUI') {
        app.style.display = data.state ? 'flex' : 'none';
    }

    if (data.action === 'startCountdown') {
        if (data.seconds === 0) {
            countdownOverlay.style.display = 'none';
        } else {
            countdownOverlay.style.display = 'flex';
            countdownNumber.textContent = data.seconds;
            
            // Re-trigger animation by removing and adding class
            countdownNumber.style.animation = 'none';
            countdownNumber.offsetHeight; /* trigger reflow */
            countdownNumber.style.animation = null;
        }
    }

    if (data.action === 'updateScore') {
        t1Name.textContent = data.t1_name;
        t1Score.textContent = data.t1_score;
        t2Name.textContent = data.t2_name;
        t2Score.textContent = data.t2_score;
    }

    if (data.action === 'addKill') {
        const killItem = document.createElement('div');
        killItem.className = 'kill-item';
        
        const killerSpan = document.createElement('span');
        killerSpan.className = 'kill-killer';
        killerSpan.textContent = data.killer;

        const weaponSpan = document.createElement('span');
        weaponSpan.className = 'kill-weapon';
        weaponSpan.textContent = ` [${data.weapon}] `;

        const victimSpan = document.createElement('span');
        victimSpan.className = 'kill-victim';
        victimSpan.textContent = data.victim;

        killItem.appendChild(killerSpan);
        killItem.appendChild(weaponSpan);
        killItem.appendChild(victimSpan);

        killfeed.appendChild(killItem);

        // Remove kill item after 5 seconds
        setTimeout(() => {
            killItem.style.animation = 'fadeOut 0.3s ease-out forwards';
            setTimeout(() => {
                killfeed.removeChild(killItem);
            }, 300);
        }, 5000);
    }
});
