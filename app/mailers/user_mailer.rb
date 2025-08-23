class UserMailer < ApplicationMailer
  default from: ENV["GMAIL_USERNAME"]
  def time_mail
    @user = params[:user]
    mail(to: @user.email, subject: "At the tone the time will be #{Time.now.strftime("%I:%M %p")}")
  end
end
