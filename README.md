# The Daily Cafe & Bistro (Kolkata) — Full-Stack Multi-Page Web App

A complete, production-ready, full-stack multi-page website, online ordering platform, Razorpay payment integration, and admin console for **The Daily Cafe & Bistro** at **5, Satyen Dutta Road, Lake Market, Kalighat, Desapriya Park, Kolkata, West Bengal 700029** (same lane as Maharaja Tea Stall, off Rash Behari Avenue).

---

## Tech Stack

- **Frontend**: React 18, React Router v6, Tailwind CSS v4, Framer Motion (`<MotionConfig reducedMotion="user">`), Lucide Icons
- **Backend**: Node.js (v26) + Express.js + Helmet + Cookie/JWT Auth + Built-in SQLite (`node:sqlite`)
- **Payments**: Razorpay Orders API, HMAC-SHA256 Server Signature Verification, Razorpay Webhook Handler, Idempotency & Retry Protection

---

## Actual Café Details Preserved

- **Name**: The Daily (`The Daily Cafe & Bistro`), Est. 2019
- **Founder / Head Chef**: Chef Urvika Kanoi
- **Sister Bistro**: `@cafeduco` (Bandra, Mumbai)
- **Address**: 5, Satyen Dutta Road, Lake Market, Kalighat, Desapriya Park, Kolkata, West Bengal 700029
- **Landmark**: Same lane as Maharaja Tea Stall, off Rash Behari Avenue (5-min / 450m walk from Kalighat Metro Gate 1/2)
- **Phone / WhatsApp**: `+91 80170 99950` (`080170 99950`)
- **Hours**: Monday–Saturday `12:00 PM – 10:30 PM` | Sunday `10:30 AM – 10:30 PM` (Sunday Brunch)
- **Ratings**: Google `4.3 ★` (`1,673+` reviews) | Zomato `4.0 ★` (`663+` votes)
- **Menu**: All 32 actual dishes & prices preserved in `shared/cafeData.js` and seeded into SQLite (`server/data/thedaily.sqlite`)
- **Official Promo Code**: `DAILY10` (10% off direct orders)

### Editable Placeholders (`shared/cafeData.js`)

Fields not provided in the original assets are clearly marked as `[EDITABLE PLACEHOLDER]` in `shared/cafeData.js`:
- `emailPlaceholder`: `hello@thedailykolkata.example`
- `gstinPlaceholder`: `19XXXXX0000X1Z5`
- `fssaiPlaceholder`: `128XXXXXXXXXXX`
- `legalEntityPlaceholder`: `The Daily Cafe & Bistro Hospitality`
- Sample editable promo codes (`SUNBRUNCH15`, `WELCOME50`) can be toggled in the Admin Dashboard.

---

## All Implemented Pages (24 Routes)

1. `/` — Home page (Hero, Featured, Best Sellers, Offers, About, Testimonials, Gallery Preview, Hours & Location, Newsletter, Instagram, Footer)
2. `/menu` — Full Menu page (Search, Category filters, Dietary filters, Sorting, Customizations)
3. `/menu/:slug` — Individual Food & Drink Product pages
4. `/about` — About Us page
5. `/our-story` — Our Story page
6. `/gallery` — Gallery page with interactive Lightbox
7. `/order` — Online Ordering Hub
8. `/cart` — Shopping Cart page (Server-verified quotes, tips, coupons, special instructions)
9. `/checkout` — Checkout page (Delivery/Pickup/Dine-In, Time slot, Razorpay + Cash/Counter)
10. `/order-confirmation/:orderNumber` — Order Confirmation & Payment Failure/Retry page
11. `/track-order` — Live Order Tracking page
12. `/reservations` — Table Reservation page with instant booking ticket
13. `/contact` — Contact Us page with inquiry form & operating hours
14. `/location` — Location & Directions page (Google Maps embed, Metro & landmark guide)
15. `/reviews` — Customer Reviews page with interactive review submission
16. `/faq` — Frequently Asked Questions page
17. `/offers` — Offers & Discounts page
18. `/privacy-policy` — Privacy Policy page
19. `/terms` — Terms & Conditions page
20. `/refund-policy` — Refund & Cancellation Policy page
21. `/login` — Customer Login page
22. `/register` — Customer Registration page
23. `/account` — Customer Account Dashboard
24. `/admin` — Admin Dashboard (Orders, Menu, Reservations, Coupons, Inquiries)

---

## Running Locally

```bash
# 1. Install dependencies
npm install

# 2. Configure environment variables (copy .env.example to .env)
#    Add RAZORPAY_KEY_ID, RAZORPAY_KEY_SECRET, RAZORPAY_WEBHOOK_SECRET for Razorpay Test/Live mode

# 3. Build frontend & run production server (serves frontend + API on http://localhost:3000)
npm run build
npm start

# Or run frontend + backend in dev mode concurrently:
npm run dev
```

## Configuring Razorpay (India: UPI, Cards, Net Banking, Wallets)

1. Create a Razorpay account and switch to **Test Mode** in the Razorpay Dashboard (`Account & Settings → API Keys`).
2. Copy your `Key ID` (`rzp_test_...`) and `Key Secret` into `.env`:
   ```env
   RAZORPAY_KEY_ID=rzp_test_xxxxxxxxxxxxx
   RAZORPAY_KEY_SECRET=xxxxxxxxxxxxxxxxxxxxxx
   RAZORPAY_WEBHOOK_SECRET=xxxxxxxxxxxxxxxxxxxxxx
   ```
3. Configure a webhook in Razorpay pointing to `https://<your-domain>/api/webhooks/razorpay` for `payment.captured`, `order.paid`, and `payment.failed`.
4. Never expose `RAZORPAY_KEY_SECRET` or `RAZORPAY_WEBHOOK_SECRET` in frontend code — all order creation, amount calculation, and HMAC-SHA256 signature verification run exclusively on the backend (`server/index.js`, `server/pricing.js`, `server/razorpay.js`).

---

## Legacy Static Files

Original HTML/CSS/JS files were preserved in `_legacy_static/` for reference.
