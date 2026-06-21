class BooksController < ApplicationController
  def new
  end

  def create
    # フォームから送られてきたデータ（タイトルと感想）を受け取る
    @book = Book.new(book_params)
    # データベースに保存
    if @book.save
      # 成功したらフラッシュメッセージを定義し、詳細画面（show）へ
      flash[:notice] = "Book was successfully created."
      redirect_to book_path(@book.id)
    else
      # 失敗したら一覧画面（index）を再表示
      @books = Book.all
      render :index, status: :unprocessable_entity
    end
  end

  def index
    # データベースのすべての本のデータを取得 @books に入れる（一覧表示用）
    @books = Book.all
    # 空のBookオブジェクトを作成 @book に入れる（新規投稿フォーム用）
    @book = Book.new
  end

  def show
    # 画面に表示したい1冊だけを取得 
    @book = Book.find(params[:id])
  end

  def edit
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      # 成功したらフラッシュメッセージを定義し、詳細画面（show）へ
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(@book)
    else
      # 失敗したら編集画面(edit)を再表示
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = Book.find(params[:id])
    book.destroy
    redirect_to '/books'
  end

  private

  # フォームの不正なデータ送信を防ぐ（ストロングパラメータ）
  def book_params
    params.require(:book).permit(:title, :body)
  end
end
