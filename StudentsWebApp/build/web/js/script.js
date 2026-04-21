// Wait for DOM to load
document.addEventListener('DOMContentLoaded', function() {
    
    // ---- Form validation for add_student.jsp ----
    const addForm = document.querySelector('form[action*="AddServlet.do"]');
    if (addForm) {
        addForm.addEventListener('submit', function(e) {
            let isValid = true;
            const ageField = addForm.querySelector('input[name="age"]');
            const markField = addForm.querySelector('input[name="markObtained"]');
            const idField = addForm.querySelector('input[name="id"]');
            
            // Clear previous custom errors
            clearErrors(addForm);
            
            // ID should be positive number
            if (idField && (isNaN(idField.value) || parseInt(idField.value) <= 0)) {
                showError(idField, 'ID must be a positive number');
                isValid = false;
            }
            
            // Age validation (1-120)
            if (ageField) {
                const age = parseInt(ageField.value);
                if (isNaN(age) || age < 1 || age > 120) {
                    showError(ageField, 'Age must be between 1 and 120');
                    isValid = false;
                }
            }
            
            // Mark validation (0-100)
            if (markField) {
                const mark = parseFloat(markField.value);
                if (isNaN(mark) || mark < 0 || mark > 100) {
                    showError(markField, 'Mark must be between 0 and 100');
                    isValid = false;
                }
            }
            
            if (!isValid) {
                e.preventDefault();
                alert('Please fix the errors in the form.');
            }
        });
    }
    
    // ---- Range validation for get_student_over_range.jsp ----
    const rangeForm = document.querySelector('form[action*="GetMarkOverRangeServlet.do"]');
    if (rangeForm) {
        rangeForm.addEventListener('submit', function(e) {
            const minField = rangeForm.querySelector('input[name="minMark"]');
            const maxField = rangeForm.querySelector('input[name="maxMark"]');
            let valid = true;
            clearErrors(rangeForm);
            
            const min = parseFloat(minField.value);
            const max = parseFloat(maxField.value);
            if (isNaN(min) || isNaN(max)) {
                showError(minField, 'Please enter valid numbers');
                valid = false;
            } else if (min >= max) {
                showError(maxField, 'Maximum must be greater than minimum');
                valid = false;
            } else if (min < 0 || max > 100) {
                showError(minField, 'Marks must be between 0 and 100');
                valid = false;
            }
            if (!valid) {
                e.preventDefault();
                alert('Please correct the range values.');
            }
        });
    }
    
    // ---- Table row highlight effect ----
    const tables = document.querySelectorAll('.data-table');
    tables.forEach(table => {
        const rows = table.querySelectorAll('tbody tr');
        rows.forEach(row => {
            row.addEventListener('click', function() {
                this.style.backgroundColor = '#fff9e6';
                setTimeout(() => {
                    this.style.backgroundColor = '';
                }, 300);
            });
        });
    });
    
    // Helper functions
    function showError(field, message) {
        field.style.borderColor = '#ef4444';
        const errorSpan = document.createElement('span');
        errorSpan.className = 'error-message';
        errorSpan.style.fontSize = '0.8rem';
        errorSpan.style.color = '#ef4444';
        errorSpan.innerText = message;
        field.parentNode.appendChild(errorSpan);
        field.addEventListener('input', function() {
            field.style.borderColor = '';
            if (errorSpan.parentNode) errorSpan.remove();
        }, { once: true });
    }
    
    function clearErrors(form) {
        form.querySelectorAll('.error-message').forEach(el => el.remove());
        form.querySelectorAll('input, select').forEach(field => field.style.borderColor = '');
    }
    
    // ---- Success message fade-out (for outcome pages) ----
    const successP = document.querySelector('.success-message');
    if (successP) {
        setTimeout(() => {
            successP.style.transition = 'opacity 1s';
            successP.style.opacity = '0';
        }, 3000);
    }
});