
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
#' DigitalAssetCatelogViewServer()
DigitalAssetCatelogViewServer <- function(input,output,session,dms_token,erp_token) {

  text_DigitalAssetCatelog_FDataAssetNumber = tsui::var_text("text_DigitalAssetCatelog_FDataAssetNumber")

  text_DigitalAssetCatelog_FDataAssetName = tsui::var_text("text_DigitalAssetCatelog_FDataAssetName")

  text_DigitalAssetCatelog_FParentNumber = tsui::var_text("text_DigitalAssetCatelog_FParentNumber")

  text_DigitalAssetCatelog_FAssetType = tsui::var_text("text_DigitalAssetCatelog_FAssetType")

  text_DigitalAssetCatelog_FIsDetail = tsui::var_text("text_DigitalAssetCatelog_FIsDetail")

  text_DigitalAssetCatelog_Flevel = tsui::var_text("text_DigitalAssetCatelog_Flevel")
  #获取参数


  shiny::observeEvent(input$btn_DigitalAssetCatelog_view,{
    # 获取变量
    FDataAssetNumber <- text_DigitalAssetCatelog_FDataAssetNumber()
    FDataAssetName <- text_DigitalAssetCatelog_FDataAssetName()
    FParentNumber <- text_DigitalAssetCatelog_FParentNumber()
    FAssetType <- text_DigitalAssetCatelog_FAssetType()
    FIsDetail <- text_DigitalAssetCatelog_FIsDetail()
    Flevel <- text_DigitalAssetCatelog_Flevel()

    # 获取非空字段和值
    fields_list <- list(
      FDataAssetNumber = FDataAssetNumber,
      FDataAssetName = FDataAssetName,
      FParentNumber = FParentNumber,
      FAssetType = FAssetType,
      FIsDetail = FIsDetail,
      Flevel = Flevel
    )

    # 筛选非空字段（去除NA和空字符串）
    non_empty_list <- fields_list[!sapply(fields_list, function(x) {
      is.na(x) || nchar(trimws(x)) == 0
    })]



    # 如果有筛选条件，添加WHERE子句
    if (length(non_empty_list) > 0) {
      # 构建WHERE条件，每个条件用 AND 连接
      where_conditions <- sapply(names(non_empty_list), function(field_name) {
        value <- non_empty_list[[field_name]]
        # 如果是字符串，加上单引号
        paste0(field_name, " = '", value, "'")
      })

      where_clause <- paste(where_conditions, collapse = " AND ")
      data = mdlDigitalAssetCatelogPkg::DigitalAssetCatelog_view(erp_token =erp_token ,where_clause = where_clause)

      tsui::run_dataTable2(id ='DigitalAssetCatelog_resultView' ,data = data)

      tsui::run_download_xlsx(id = 'dl_DigitalAssetCatelog',data =data ,filename ='数据资产目录.xlsx' )


    } else {
      # 没有筛选条件，直接使用基础SQL
      where_clause=""
      data =mdlDigitalAssetCatelogPkg::DigitalAssetCatelog_view(erp_token =erp_token ,where_clause = where_clause)

      tsui::run_dataTable2(id ='DigitalAssetCatelog_resultView' ,data = data)

      tsui::run_download_xlsx(id = 'dl_DigitalAssetCatelog',data =data ,filename ='数据资产目录.xlsx' )
    }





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
#' DigitalAssetCatelogServer()
DigitalAssetCatelogServer <- function(input,output,session,dms_token,erp_token) {
  DigitalAssetCatelogViewServer(input = input,output = output,session = session,dms_token = dms_token,erp_token=erp_token)

}
