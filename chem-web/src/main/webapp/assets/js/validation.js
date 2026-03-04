/**
 * validation.js - Client-side form validation
 */

function validateEmail(email) {
    return /^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/.test(email);
}

function validatePhone(phone) {
    return /^(0|\+84)[0-9]{9,10}$/.test(phone);
}

function validatePassword(password) {
    return password && password.length >= 6;
}

function validateUsername(username) {
    return /^[a-zA-Z0-9._-]+$/.test(username) && username.length <= 50;
}

function showFieldError(inputId, message) {
    const input = document.getElementById(inputId);
    if (!input) return;
    input.style.borderColor = '#ef4444';
    let err = input.parentElement.querySelector('.field-error');
    if (!err) {
        err = document.createElement('span');
        err.className = 'field-error';
        err.style.cssText = 'color:#ef4444;font-size:12px;display:block;margin-top:4px;';
        input.parentElement.appendChild(err);
    }
    err.textContent = message;
}

function clearFieldError(inputId) {
    const input = document.getElementById(inputId);
    if (!input) return;
    input.style.borderColor = '';
    const err = input.parentElement.querySelector('.field-error');
    if (err) err.remove();
}
