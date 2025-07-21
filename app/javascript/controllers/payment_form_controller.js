import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["card", "errors", "submit"]
  static values = { 
    publishableKey: String,
    paymentIntentId: String,
    amount: Number
  }

  connect() {
    this.stripe = Stripe(this.publishableKeyValue)
    this.elements = this.stripe.elements()
    
    this.card = this.elements.create('card', {
      style: {
        base: {
          fontSize: '16px',
          color: '#424770',
          '::placeholder': {
            color: '#aab7c4',
          },
        },
        invalid: {
          color: '#9e2146',
        },
      },
    })
    
    this.card.mount(this.cardTarget)
    this.setupEventListeners()
  }

  setupEventListeners() {
    this.card.addEventListener('change', ({error}) => {
      if (error) {
        this.errorsTarget.textContent = error.message
      } else {
        this.errorsTarget.textContent = ''
      }
    })
  }

  async processPayment(event) {
    event.preventDefault()
    
    this.submitTarget.disabled = true
    this.submitTarget.textContent = 'Processing...'
    
    try {
      const {error, paymentIntent} = await this.stripe.confirmCardPayment(
        this.paymentIntentIdValue,
        {
          payment_method: {
            card: this.card,
            billing_details: {
              email: this.element.querySelector('input[type="email"]')?.value || '',
            },
          }
        }
      )
      
      if (error) {
        this.errorsTarget.textContent = error.message
        this.submitTarget.disabled = false
        this.submitTarget.textContent = `Pay $${(this.amountValue / 100).toFixed(2)}`
      } else {
        if (paymentIntent.status === 'succeeded') {
          this.errorsTarget.textContent = ''
          this.submitTarget.textContent = 'Payment Successful!'
          this.submitTarget.classList.remove('bg-blue-600', 'hover:bg-blue-700')
          this.submitTarget.classList.add('bg-green-600')
          
          // Show success message
          this.showSuccessMessage('Payment completed successfully!')
        }
      }
    } catch (error) {
      this.errorsTarget.textContent = 'An unexpected error occurred. Please try again.'
      this.submitTarget.disabled = false
      this.submitTarget.textContent = `Pay $${(this.amountValue / 100).toFixed(2)}`
    }
  }

  showSuccessMessage(message) {
    const successDiv = document.createElement('div')
    successDiv.className = 'bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded mt-4'
    successDiv.textContent = message
    
    this.element.appendChild(successDiv)
  }
} 