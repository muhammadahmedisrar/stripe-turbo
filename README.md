# Stripe Demo App with Rails 7, Hotwire, and Turbo

A comprehensive Rails 7 demo application showcasing Stripe payment integration with modern Hotwire and Turbo features for dynamic, real-time user experiences.

## 🚀 Features

### Stripe Integration
- **Product Management**: Create and manage products with Stripe product/price synchronization
- **Payment Processing**: Secure payment processing with Stripe Elements
- **Webhook Handling**: Real-time payment status updates via Stripe webhooks
- **Order Management**: Complete order lifecycle with payment tracking

### Hotwire & Turbo Features
- **Turbo Streams**: Real-time updates without page refreshes
- **Turbo Frames**: Dynamic form submissions and content updates
- **Turbo Broadcasts**: Live order status updates across multiple browser tabs
- **Stimulus Controllers**: Interactive JavaScript components
- **Progressive Enhancement**: Works without JavaScript, enhanced with it

### Modern UI/UX
- **Tailwind CSS**: Beautiful, responsive design
- **Real-time Feedback**: Live order status updates
- **Smooth Animations**: CSS transitions and hover effects
- **Mobile-First**: Responsive design for all devices

## 🛠️ Technology Stack

- **Rails 7.1+** with modern defaults
- **PostgreSQL** database
- **Stripe** payment processing
- **Hotwire** (Turbo + Stimulus)
- **Tailwind CSS** for styling
- **esbuild** for JavaScript bundling

## 📋 Prerequisites

- Ruby 3.2+
- PostgreSQL
- Node.js 18+
- Yarn
- Stripe account

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone <repository-url>
cd stripe-demo-app
bundle install
yarn install
```

### 2. Database Setup

```bash
rails db:create
rails db:migrate
```

### 3. Stripe Configuration

#### Option A: Environment Variables
```bash
export STRIPE_SECRET_KEY=sk_test_...
export STRIPE_PUBLISHABLE_KEY=pk_test_...
export STRIPE_WEBHOOK_SECRET=whsec_...
```

#### Option B: Rails Credentials
```bash
rails credentials:edit
```

Add your Stripe keys:
```yaml
stripe:
  secret_key: sk_test_...
  publishable_key: pk_test_...
  webhook_secret: whsec_...
```

### 4. Set Up Sample Data

```bash
rails stripe:setup
```

This will create sample products in both your local database and Stripe.

### 5. Start the Application

```bash
bin/dev
```

Visit `http://localhost:3000` to see the application.

## 🔧 Stripe Webhook Setup

### 1. Install Stripe CLI

```bash
# macOS
brew install stripe/stripe-cli/stripe

# Or download from https://github.com/stripe/stripe-cli/releases
```

### 2. Login to Stripe

```bash
stripe login
```

### 3. Forward Webhooks to Local Development

```bash
stripe listen --forward-to localhost:3000/stripe/webhooks
```

This will provide you with a webhook signing secret to use in your configuration.

## 🧪 Testing

### Stripe Test Cards

Use these test card numbers for testing:

- **Success**: `4242 4242 4242 4242`
- **Decline**: `4000 0000 0000 0002`
- **Requires Authentication**: `4000 0025 0000 3155`

### Test Scenarios

1. **Successful Payment Flow**:
   - Browse products
   - Create an order
   - Complete payment with test card `4242 4242 4242 4242`
   - Watch real-time status updates

2. **Failed Payment Flow**:
   - Use test card `4000 0000 0000 0002`
   - Observe error handling and status updates

3. **Real-time Updates**:
   - Open order page in multiple browser tabs
   - Complete payment in one tab
   - Watch status update in all tabs simultaneously

## 📁 Project Structure

```
app/
├── controllers/
│   ├── products_controller.rb    # Product browsing with Turbo
│   ├── orders_controller.rb      # Order creation and Stripe integration
│   └── stripe_controller.rb      # Webhook handling
├── models/
│   ├── product.rb               # Product model with Stripe sync
│   ├── order.rb                 # Order model with payment tracking
│   └── order_item.rb            # Order line items
├── views/
│   ├── products/                # Product views with Turbo Streams
│   ├── orders/                  # Order views with real-time updates
│   └── shared/                  # Shared components
└── javascript/
    └── controllers/             # Stimulus controllers
```

## 🔄 Hotwire Features Demonstrated

### Turbo Streams
- Real-time product updates
- Dynamic form submissions
- Live order status changes

### Turbo Frames
- Inline form updates
- Content replacement without full page loads

### Turbo Broadcasts
- Cross-tab order status synchronization
- Live payment confirmation updates

### Stimulus Controllers
- Interactive form validation
- Dynamic total calculation
- Stripe Elements integration

## 🎨 UI/UX Features

### Responsive Design
- Mobile-first approach
- Tailwind CSS utility classes
- Smooth transitions and animations

### Real-time Feedback
- Live order status indicators
- Payment processing states
- Error handling with user-friendly messages

### Progressive Enhancement
- Works without JavaScript
- Enhanced experience with Hotwire
- Graceful degradation

## 🔒 Security Features

- CSRF protection
- Stripe webhook signature verification
- Secure payment processing
- Input validation and sanitization

## 🚀 Deployment

### Environment Variables
Ensure these are set in production:
- `STRIPE_SECRET_KEY`
- `STRIPE_PUBLISHABLE_KEY`
- `STRIPE_WEBHOOK_SECRET`
- `DATABASE_URL`
- `RAILS_MASTER_KEY`

### Webhook Configuration
Set up your Stripe webhook endpoint in the Stripe dashboard:
- URL: `https://yourdomain.com/stripe/webhooks`
- Events: `payment_intent.succeeded`, `payment_intent.payment_failed`

## 📄 License

This project is licensed under the MIT License.

---

**Happy coding! 🎉**
