// FAQ Accordion Enhancement Script

document.addEventListener('DOMContentLoaded', function() {
    const faqItems = document.querySelectorAll('.faq-item');
    
    // Add smooth scrolling when FAQ item is opened
    faqItems.forEach(item => {
        const summary = item.querySelector('summary');
        
        summary.addEventListener('click', function(e) {
            // Close other FAQ items when one is opened (optional accordion behavior)
            const isOpen = item.hasAttribute('open');
            
            // Optional: Uncomment the following lines to close other items when one is opened
            /*
            if (!isOpen) {
                faqItems.forEach(otherItem => {
                    if (otherItem !== item) {
                        otherItem.removeAttribute('open');
                    }
                });
            }
            */
            
            // Smooth scroll to the opened item after a short delay
            if (!isOpen) {
                setTimeout(() => {
                    item.scrollIntoView({ 
                        behavior: 'smooth', 
                        block: 'nearest' 
                    });
                }, 300);
            }
        });
    });
    
    // Add keyboard navigation support
    faqItems.forEach((item, index) => {
        const summary = item.querySelector('summary');
        
        summary.addEventListener('keydown', function(e) {
            // Arrow down - move to next FAQ
            if (e.key === 'ArrowDown') {
                e.preventDefault();
                const nextItem = faqItems[index + 1];
                if (nextItem) {
                    nextItem.querySelector('summary').focus();
                }
            }
            
            // Arrow up - move to previous FAQ
            if (e.key === 'ArrowUp') {
                e.preventDefault();
                const prevItem = faqItems[index - 1];
                if (prevItem) {
                    prevItem.querySelector('summary').focus();
                }
            }
        });
    });
    
    console.log('FAQ section initialized with', faqItems.length, 'questions');
});