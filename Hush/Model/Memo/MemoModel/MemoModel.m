//
//  MemoModel.m
//  PushPal
//
//  Created by 刘一夫 on 2025/11/6.
//

#import "MemoModel.h"
#import "PrefixHeader.h"

@implementation MemoModel

+ (NSMutableArray<MemoModel *> *)allMemos {
    static NSMutableArray *memos = nil;
    
    if (memos) {
        return memos;
    }
    
    @synchronized (self) {
        if (!memos) {
            memos = [NSMutableArray array];
            
            // 尝试从文件加载
            NSArray *savedMemos = [NSArray arrayWithJsonFile:[self filePath] elementClass:[MemoModel class]];
            if (savedMemos) {
                [memos addObjectsFromArray:savedMemos];
            }
            
//            // 如果没有数据，创建示例数据
//            if (memos.count == 0) {
//                [self createSampleData];
//            }
        }
    }
    
    return memos;
}

//+ (void)createSampleData {
//    MemoModel *sampleMemo = [[MemoModel alloc] init];
//    sampleMemo.memoId = (NSInteger)[[NSDate date] timeIntervalSince1970];
//    sampleMemo.title = @"欢迎使用备忘录";
//    sampleMemo.content = @"这是一个示例备忘录。点击右下角的+按钮创建新的备忘录。";
//    sampleMemo.createTime = [NSDate date];
//    sampleMemo.updateTime = [NSDate date];
//    
//    [[self allMemos] addObject:sampleMemo];
//    [self saveMemos];
//}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super init];
    if (self) {
        self.memoId = [coder decodeIntegerForKey:@"memoId"];
        self.title = [coder decodeObjectForKey:@"title"];
        self.content = [coder decodeObjectForKey:@"content"];
        self.createTime = [coder decodeObjectForKey:@"createTime"];
        self.updateTime = [coder decodeObjectForKey:@"updateTime"];
        self.isPinned = [coder decodeBoolForKey:@"isPinned"];
    }
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder {
    [coder encodeInteger:self.memoId forKey:@"memoId"];
    [coder encodeObject:self.title forKey:@"title"];
    [coder encodeObject:self.content forKey:@"content"];
    [coder encodeObject:self.createTime forKey:@"createTime"];
    [coder encodeObject:self.updateTime forKey:@"updateTime"];
    [coder encodeBool:self.isPinned forKey:@"isPinned"];
}

- (NSDictionary *)dictionaryRepresentation {
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    dict[@"memoId"] = @(self.memoId);
    dict[@"title"] = self.title ?: @"";
    dict[@"content"] = self.content ?: @"";
    dict[@"createTime"] = @([self.createTime timeIntervalSince1970]);
    dict[@"updateTime"] = @([self.updateTime timeIntervalSince1970]);
    dict[@"isPinned"] = @(self.isPinned);
    return dict;
}

+ (void)saveMemos {
    [[MemoModel allMemos] writeToJsonFile:[self filePath]];
}

+ (void)addMemo:(MemoModel *)memo {
    if (!memo.memoId) {
        memo.memoId = [[NSDate date] timeIntervalSince1970];
    }
    if (!memo.createTime) {
        memo.createTime = [NSDate date];
    }
    memo.updateTime = [NSDate date];
    
    // 置顶的备忘录放在前面
    if (memo.isPinned) {
        [[MemoModel allMemos] insertObject:memo atIndex:0];
    } else {
        [[MemoModel allMemos] addObject:memo];
    }
    [self saveMemos];
}

+ (void)updateMemo:(MemoModel *)memo {
    memo.updateTime = [NSDate date];
    [self saveMemos];
}

+ (void)clearMemo {
    [[MemoModel allMemos] removeAllObjects];
    [self saveMemos];
}

+ (void)deleteMemo:(NSInteger)memoId {
    NSMutableArray *memos = [MemoModel allMemos];
    MemoModel *memoToDelete = nil;
    
    for (MemoModel *memo in memos) {
        if (memo.memoId == memoId) {
            memoToDelete = memo;
            break;
        }
    }
    
    if (memoToDelete) {
        [memos removeObject:memoToDelete];
        [self saveMemos];
    }
}

+ (NSArray<MemoModel *> *)searchMemosWithKeyword:(NSString *)keyword {
    if (keyword.length == 0) {
        return [MemoModel allMemos];
    }
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"title CONTAINS[cd] %@ OR content CONTAINS[cd] %@", keyword, keyword];
    return [[MemoModel allMemos] filteredArrayUsingPredicate:predicate];
}

+ (MemoModel *)memoWithId:(NSInteger)memoId {
    for (MemoModel *memo in [self allMemos]) {
        if (memo.memoId == memoId) {
            return memo;
        }
    }
    return nil;
}

#pragma mark - Private
+ (NSString *)filePath {
    return [NSFileManager documentFilePathWithName:@"Memos.json"];
}

@end
