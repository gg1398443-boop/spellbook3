class PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]

  def index
    @posts = Post.all
  end

  def show
    @comments = @post.comments
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.new(post_params)

    if !@post.save
      flash[:notice] = "The post could not be created."
      render :new
    else
      redirect_to @post
    end
  end

  def edit
  end

  def update
    if !@post.update(post_params)
      flash[:notice] = "The post could not be edited."
    end

    redirect_to @post
  end

  def destroy
    @post.destroy!

    redirect_to posts_path
  end

  private

  def set_post
    @post = Post.find(params.expect(:id))
  end

  def post_params
    params.expect(post: [ :title, :content ])
  end
end
