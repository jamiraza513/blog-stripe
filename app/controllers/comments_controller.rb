class CommentsController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @post, notice: "Comment added successfully."
    else
      redirect_to @post, alert: "Failed to add comment."
    end
  end


  def destroy
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
    if @comment.user == current_user || @post.user == current_user
     @comment.destroy
      redirect_to @post, notice: "Comment deleted successfully."
    else
      redirect_to @post, alert: "Failed to delete comment."
    end
  end

  def edit
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
  end

  def update
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])

    if@comment.update(comment_params)
      redirect_to @post, notice: "Comment updated successfully."
    else
      redirect_to @post, alert: "Failed to update comment."
    end
  end



  private
  def comment_params
    params.require(:comment).permit(:body)
  end
end
