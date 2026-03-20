/**
 * Content script for FinanceGPT extension
 */

console.log('FinanceGPT Content script loaded');

// Detect financial information on the page
function detectFinancialData() {
    const patterns = {
        email: /[\w\.-]+@[\w\.-]+\.\w+/g,
        phoneNumber: /\b\d{3}[-.]?\d{3}[-.]?\d{4}\b/g,
        currency: /\$\d+(?:,\d{3})*(?:\.\d{2})?/g,
    };
    
    const pageText = document.body.innerText;
    const detectedData = {};
    
    for (const [key, pattern] of Object.entries(patterns)) {
        const matches = pageText.match(pattern);
        if (matches) {
            detectedData[key] = matches;
        }
    }
    
    return detectedData;
}

// Listen for messages from popup
chrome.runtime.onMessage.addListener((request, sender, sendResponse) => {
    if (request.action === 'getFinancialData') {
        const data = detectFinancialData();
        sendResponse({ data });
    }
});
