class FriendshipsController < ApplicationController
  def index
    @friendships = current_user.friendships.all
  end

  def create
    friendship = current_user.friendships.new(friend_id: friendship_params[:friend_id])
    # the ones who accept the request, own the friendship
    current_user.received_requests.find_by(requestor_id: friendship_params[:friend_id]).destroy!

    if !friendship.save
      flash[:notice] = "But it refused."
    end

    redirect_back(fallback_location: requests_path)
  end

  def destroy
    friendship = current_user.friendships.find(params[:id])
    friendship.destroy!

    redirect_back(fallback_location: requests_path) # if this does not work, change to _url
  end

  private

  def friendship_params
    params.expect(friendship: [ :friend_id ])
  end
end
