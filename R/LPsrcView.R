
#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' LPsrcViewViewServer()
LPsrcViewViewServer <- function(input,output,session,dms_token,erp_token) {

  text_LPsrcView_DataTable = tsui::var_text("text_LPsrcView_DataTable")


  shiny::observeEvent(input$btn_LPsrcView_view,{
    # 获取变量
    FDataTableName <- text_LPsrcView_DataTable()


    data =mdlDigitalAssetCatelogPkg::LPsrcView_view(erp_token =erp_token ,FDataTableName = FDataTableName)

    tsui::run_dataTable2(id ='LPsrcView_resultView' ,data = data)

    filename = paste(FDataTableName,'.xlsx')


    tsui::run_download_xlsx(id = 'dl_LPsrcView',data =data ,filename =filename )






  })



}


#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' LPsrcViewServer()
LPsrcViewServer <- function(input,output,session,dms_token,erp_token) {
  LPsrcViewViewServer(input = input,output = output,session = session,dms_token = dms_token,erp_token=erp_token)

}
