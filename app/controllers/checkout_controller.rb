class CheckoutController < ApplicationController
  def create
    session = Stripe::Checkout::Session.create(
      mode: 'payment', # single payment, subscription ke liye 'subscription'
      payment_method_types: ['card'], # Stripe page pe card option show hoga
      line_items: [{
                     price_data: {
                       currency: 'usd',
                       product_data: {
                         name: 'Pro Access'
                       },
                       unit_amount: 1500 # amount in cents (=$15)
                     },
                     quantity: 1
                   }],
      success_url: root_url + '?success=true',
      cancel_url: root_url + '?canceled=true'
    )

    redirect_to session.url, allow_other_host: true
  end
end
