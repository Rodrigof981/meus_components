 function showTab(tabId) {
      document.querySelectorAll('.tab').forEach(btn => btn.classList.remove('active'));
      document.querySelectorAll('.content-box').forEach(box => box.style.display = 'none');

      document.querySelector(`[onclick*="${tabId}"]`).classList.add('active');
      document.getElementById(tabId).style.display = 'block';
    }