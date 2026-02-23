// Robust Content Management System
const CMS_STORAGE_KEY = 'cpanhsWebsiteContent';

function initializeContentStorage() {
    if (!localStorage.getItem(CMS_STORAGE_KEY)) {
        const defaultContent = {
            pages: {
                home: {
                    welcome: {
                        title: "Welcome to Colonel Patrocino Artuz National High School of Tapaz Capiz!",
                        subtitle: "Empowering Minds, Shaping Futures"
                    },
                    highlights: [
                        {
                            title: "Quality Education from DEPED",
                            description: "Providing excellent education to shape tomorrow's leaders"
                        },
                        {
                            title: "Dedicated Faculty",
                            description: "Expert teachers committed to student success"
                        },
                        {
                            title: "Modern Facilities",
                            description: "State-of-the-art facilities for optimal learning"
                        }
                    ]
                },
                about: {
                    // About page content structure
                    mission: "",
                    vision: "",
                    history: ""
                },
                academics: {
                    // Academics content structure
                    programs: [],
                    curriculum: "",
                    requirements: ""
                },
                contact: {
                    // Contact information
                    address: "",
                    phone: "",
                    email: "",
                    officeHours: ""
                }
            },
            updates: [],
            events: []
        };
        
        localStorage.setItem(CMS_STORAGE_KEY, JSON.stringify(defaultContent));
    }
}

function getWebsiteContent() {
    return JSON.parse(localStorage.getItem(CMS_STORAGE_KEY));
}

function updatePageContent(page, content) {
    const websiteContent = getWebsiteContent();
    websiteContent.pages[page] = content;
    localStorage.setItem(CMS_STORAGE_KEY, JSON.stringify(websiteContent));
    cmsDebug('Page content updated:', page, content);
}

function addUpdate(update) {
    const websiteContent = getWebsiteContent();
    update.id = Date.now();
    update.date = new Date().toISOString();
    websiteContent.updates.unshift(update);
    localStorage.setItem(CMS_STORAGE_KEY, JSON.stringify(websiteContent));
    cmsDebug('Update added:', update);
    return update;
}

function deleteUpdate(updateId) {
    const websiteContent = getWebsiteContent();
    websiteContent.updates = websiteContent.updates.filter(u => u.id !== updateId);
    localStorage.setItem(CMS_STORAGE_KEY, JSON.stringify(websiteContent));
    cmsDebug('Update deleted:', updateId);
}

function cmsDebug(...args) {
    console.log('[CMS DEBUG]', ...args);
}

function updateWebsiteDisplay(page) {
    // Implement page-specific display logic here
    cmsDebug('Display updated for page:', page);
}

// Export functions
window.cmsSystem = {
    initialize: initializeContentStorage,
    getContent: getWebsiteContent,
    updatePage: updatePageContent,
    addUpdate: addUpdate,
    deleteUpdate: deleteUpdate,
    addEvent: addEvent,
    deleteEvent: deleteEvent
};