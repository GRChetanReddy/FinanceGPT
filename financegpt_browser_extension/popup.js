/**
 * Popup script for FinanceGPT browser extension
 */

document.addEventListener('DOMContentLoaded', () => {
    const openAppButton = document.getElementById('openApp');
    
    openAppButton.addEventListener('click', () => {
        chrome.tabs.create({ url: 'http://localhost:3000' });
    });
});
