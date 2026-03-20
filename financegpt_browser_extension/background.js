/**
 * Background service worker for FinanceGPT extension
 */

chrome.runtime.onInstalled.addListener(() => {
    console.log('FinanceGPT Extension installed');
});

chrome.runtime.onMessage.addListener((request, sender, sendResponse) => {
    if (request.action === 'getFinancialData') {
        // Handle financial data extraction
        console.log('Processing financial data from:', sender.url);
    }
});
