
  class PostsController < ApplicationController

    before_action :set_post, only: [:show, :edit, :update, :destroy]
    before_action :authenticate_user!, except: [:index, :show]
    before_action :correct_user, only: [:edit, :update, :destroy]


    def index
      @posts = Post.all.order(created_at: :desc)
    end

    def show
      @post = Post.find(params[:id])

      respond_to do |format|
        format.html # default HTML show page
        format.pdf do
          pdf = Prawn::Document.new

          pdf.text "Post Details", size: 24, style: :bold, align: :center
          pdf.move_down 20

          # Table data
          data = [["Title", "Content", "Author", "Created At"]]
          data << [@post.title, @post.content, @post.user.name, @post.created_at.strftime("%B %d, %Y")]

          # Table styling
          pdf.table(data, header: true, width: pdf.bounds.width) do
            row(0).font_style = :bold
            row(0).background_color = 'DDDDDD'
            cells.padding = 8
            cells.borders = [:bottom]
          end

          send_data pdf.render,
                    filename: "#{@post.title&.parameterize || 'post'}.pdf",

          type: "application/pdf",
                    disposition: "attachment"
        end
      end
    end



    def new
      @post = current_user.posts.build
    end

    def create
      @post = current_user.posts.build(post_params)
      if @post.save
        redirect_to posts_path, notice: "Post created successfully!"
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      # @post set by set_post
    end

    def update
      if @post.update(post_params)
        redirect_to @post, notice: "Post updated successfully!"
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @post.destroy
      redirect_to posts_path, notice: "Post deleted successfully!"
    end



    private
    def correct_user
    @post = Post.find(params[:id])
    redirect_to root_path, alert: "Not authorized" unless @post.user == current_user
    end
    def post_params
      params.require(:post).permit(:title, :content)
    end
    def set_post
    @post = Post.find(params[:id])
    end
  end

