class BlogPostsController < ApplicationController
  # This controller handles the CRUD operations for blog posts
  # It includes actions to create, read, update, and delete blog posts

  # The index action retrieves all blog posts and renders the index view
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Hello From BlogPostsController"

  before_action :authenticate_user!, except: [:index, :show] # rubocop:disable Layout/SpaceInsideArrayLiteralBrackets
  before_action :set_blog_post, except: [:index, :new, :create] # rubocop:disable Layout/SpaceInsideArrayLiteralBrackets
  def index
    # Retrieve all blog posts from the database
    # This will be used to display a list of all blog posts
    # @blog_posts = BlogPost.all
    @blog_posts = BlogPost.all
    # render plain: "Hello From BlogPostsController"
  end

  # This action is used to show a specific blog post by its ID
  # It finds the blog post by ID and renders the show view
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Showing blog post with ID: #{params[:id]}"
  def show
    # Find the blog post by ID and assign it to @blog_post
    # @blog_post = BlogPost.find(params[:id])
    # render plain: "Showing blog post with ID: #{params[:id]}"

  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end

  # This action is used to render the form for creating a new blog post
  # It initializes a new BlogPost object and renders the form view
  # If you want to render plain text, you can uncomment the line below
  # render plain: "New blog post form"
  def new
    # if user_signed_in? # rubocop:disable Layout/CommentIndentation
      # Initialize a new BlogPost object for the form
      @blog_post = BlogPost.new
      # render plain: "New blog post form" # rubocop:disable Layout/CommentIndentation
  end

  # This action is used to create a new blog post
  # It takes the parameters from the form, creates a new blog post, and saves it
  # If successful, it redirects to the show page of the new blog post
  # If there are validation errors, it renders the new form again with errors
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Creating a new blog post"
  def create
    # Create a new blog post with the parameters from the form
    # If the blog post is saved successfully, redirect to the show page
    # If there are validation errors, render the new form again with errors
    # render plain: "Creating a new blog post"
    # Initialize a new BlogPost object with the parameters from the form
    # @blog_post = BlogPost.new(params[:blog_post])
    # render plain: "Creating a new blog post"
    # render plain: "Creating a new blog post with title: #{params[:blog_post
    @blog_post = BlogPost.new(blog_post_params)
    if @blog_post.save
      redirect_to @blog_post, notice: "Blog post was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # This action is used to render the form for editing an existing blog post
  # It finds the blog post by ID and renders the edit view
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Editing blog post with ID: #{params[:id]}"
  # It also handles the case where the blog post is not found
  # If the blog post is not found, it redirects to the root path with an alert
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Editing blog post with ID: #{params[:id]}"
  def edit
    # @blog_post = BlogPost.find(params[:id])
    # render plain: "Editing blog post with ID: #{params[:id]}"
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end

  # This action is used to update an existing blog post
  # It finds the blog post by ID, updates it with the parameters from the form,
  # If successful, it redirects to the show page of the updated blog post
  # If there are validation errors, it renders the edit form again with errors
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Updating blog post with ID: #{params[:id]}"
  def update
    # @blog_post = BlogPost.find(params[:id])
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
    # @blog_post = BlogPost.find(params[:id])
    @blog_post.destroy
    #   redirect_to blog_posts_path, notice: "Blog post was successfully deleted."
    # rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end

  # This method is used to define the strong parameters for blog posts
  # It ensures that only the allowed parameters are used for creating or updating blog posts
  # This is a security measure to prevent mass assignment vulnerabilities
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Defining strong parameters for blog posts"
  private
  def blog_post_params
    params.require(:blog_post).permit(:title, :body)
  end

  # This method is used to set the blog post instance variable
  # It finds the blog post by ID and assigns it to @blog_post
  # If the blog post is not found, it redirects to the root path with an alert
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Setting blog post with ID: #{params[:id]}"
  def set_blog_post
    @blog_post = BlogPost.find(params[:id])
  rescue ActionRecord::RecordNotFound
    redirect_to root_path, alert: "Blog post not found."
  end
  # This method is used to authenticate the user before allowing access to certain actions
  # It checks if the user is signed in and redirects to the sign-in page if not
  # If you want to render plain text, you can uncomment the line below
  # render plain: "Authenticating user"
  private
  # This method checks if the user is signed in before allowing access to certain actions
  def authenticate_user!
    unless user_signed_in?
      redirect_to new_user_session_path, alert: "You must be signed in to continue." unless user_signed_in?
    end
  end
end
