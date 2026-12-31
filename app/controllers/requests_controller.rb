class RequestsController < ApplicationController
  def index
    @received = current_user.received_requests.all
    @sent = current_user.sent_requests.all
  end

  def create
    request = Request.new(request_params)

    if !request.save
      flash[:notice] = "You tried to send the request, until suddently... (it dissapeared)"
    end

    redirect_back(fallback_location: requests_path) # for now, change to users index later...
  end

  def destroy
    request = Request.find(params[:id])
    request.destroy!

    redirect_back(fallback_location: requests_path) # if this does not work, change to _url
  end

  private

  def request_params
    params.expect(request: [ :receiver_id, :requestor_id ])
  end
end
