//
//  MemoModel.h
//  PushPal
//
//  Created by 刘一夫 on 2025/11/6.
//

#import <Foundation/Foundation.h>

@interface MemoModel : NSObject

@property (nonatomic, assign) NSInteger memoId;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, strong) NSDate *createTime;
@property (nonatomic, strong) NSDate *updateTime;
@property (nonatomic, assign) BOOL isPinned; // 是否置顶

+ (NSMutableArray<MemoModel *> *)allMemos;
+ (void)saveMemos;
+ (void)addMemo:(MemoModel *)memo;
+ (void)updateMemo:(MemoModel *)memo;
+ (void)deleteMemo:(NSInteger)memoId;
+ (NSArray<MemoModel *> *)searchMemosWithKeyword:(NSString *)keyword;
+ (MemoModel *)memoWithId:(NSInteger)memoId;
+ (void)clearMemo;

@end
