class BlogPostsController < ApplicationController
  def index
    @blog_posts = BlogPost.all
    # render plain: "Hello From BlogPostsController"
  end

  def show
    @blog_post = BlogPost.find(params[:id])
    # render plain: "Showing blog post with ID: #{params[:id]}"

  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end
  def new
    @blog_post = BlogPost.new
    # render plain: "New blog post form"
  end

  def create
    @blog_post = BlogPost.new(blog_post_params)
    if @blog_post.save
      redirect_to @blog_post, notice: "Blog post was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @blog_post = BlogPost.find(params[:id])
    # render plain: "Editing blog post with ID: #{params[:id]}"
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end

  def update
    @blog_post = BlogPost.find(params[:id])
    if @blog_post.update(blog_post_params)
      redirect_to @blog_post, notice: "Blog post was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end

  # This action is used to delete a blog post --> Def destroy
  # It finds the blog post by ID and destroys it
  # If successful, it redirects to the index with a success notice
  def destroy
    # Find the blog post by ID and destroy it
    @blog_post = BlogPost.find(params[:id])
    @blog_post.destroy
    redirect_to blog_posts_path, notice: "Blog post was successfully deleted."
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end

  private
  def blog_post_params
    params.require(:blog_post).permit(:title, :body)
  end
end
