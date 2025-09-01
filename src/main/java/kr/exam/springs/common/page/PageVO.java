package kr.exam.springs.common.page;

public class PageVO {
    private int page = 1;    // 현재 페이지
    private int size = 10;   // 페이지당 글 개수
    private int totalCount;  // 전체 글 수

    public int getPage() { return page; }
    public void setPage(int page) { this.page = page; }

    public int getSize() { return size; }
    public void setSize(int size) { this.size = size; }

    public int getOffset() {
        return (page - 1) * size;
    }

    public int getTotalPage() {
        return (int) Math.ceil((double) totalCount / size);
    }

    public int getTotalCount() { return totalCount; }
    public void setTotalCount(int totalCount) { this.totalCount = totalCount; }

    @Override
    public String toString() {
        return "PageVO [page=" + page + ", size=" + size + ", totalCount=" + totalCount + "]";
    }
}
