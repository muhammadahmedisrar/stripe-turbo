import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["quantity", "total", "submit"]
  static values = { price: Number }

  connect() {
    this.updateTotal()
  }

  updateTotal() {
    const quantity = parseInt(this.quantityTarget.value) || 1
    const total = (this.priceValue * quantity).toFixed(2)
    this.totalTarget.textContent = `$${total}`
  }

  validateForm() {
    const email = this.element.querySelector('input[type="email"]').value
    const quantity = parseInt(this.quantityTarget.value) || 0
    
    if (!email || !this.isValidEmail(email)) {
      this.showError("Please enter a valid email address")
      return false
    }
    
    if (quantity < 1) {
      this.showError("Quantity must be at least 1")
      return false
    }
    
    return true
  }

  isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    return emailRegex.test(email)
  }

  showError(message) {
    // Remove existing error
    const existingError = this.element.querySelector('.error-message')
    if (existingError) {
      existingError.remove()
    }
    
    // Add new error
    const errorDiv = document.createElement('div')
    errorDiv.className = 'error-message bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded mt-4'
    errorDiv.textContent = message
    
    this.element.appendChild(errorDiv)
    
    // Auto-remove after 5 seconds
    setTimeout(() => {
      if (errorDiv.parentNode) {
        errorDiv.remove()
      }
    }, 5000)
  }
} 